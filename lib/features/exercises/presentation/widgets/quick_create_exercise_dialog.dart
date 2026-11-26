import 'package:pyrosfitmovil/core/utils/exercise_filter.dart';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:pyrosfitmovil/core/extensions/l10n_extension.dart';
import 'package:pyrosfitmovil/core/services/routine_service.dart';
import 'package:pyrosfitmovil/core/services/storage_service.dart';
import 'package:pyrosfitmovil/features/auth/presentation/controllers/auth_provider.dart';
import 'package:pyrosfitmovil/features/clients/presentation/providers/routines_provider.dart';
import 'package:pyrosfitmovil/features/exercises/presentation/widgets/exercise_video_selector.dart';
import 'package:pyrosfitmovil/theme/app_theme.dart';

/// Modal para crear un ejercicio rápido con soporte de video demostrativo (Enlace o Cloudflare R2).
/// Réplica exacta del diálogo 'Crear ejercicio rápido' de la versión web (FitnessCoco).
class QuickCreateExerciseDialog extends StatefulWidget {
  final int? initialMuscleGroupId;

  const QuickCreateExerciseDialog({super.key, this.initialMuscleGroupId});

  @override
  State<QuickCreateExerciseDialog> createState() =>
      _QuickCreateExerciseDialogState();
}

class _QuickCreateExerciseDialogState extends State<QuickCreateExerciseDialog> {
  static Map<String, dynamic>? _quickDraft;
  bool _wasSavedSuccessfully = false;

  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _descriptionController;

  int? _selectedMuscleGroupId;
  int _videoMode = 0; // 0: Enlace Web (YouTube), 1: Subir Video a R2
  String _videoUrl = '';
  XFile? _selectedFile;
  Uint8List? _videoBytes;

  bool _isSaving = false;
  bool _isUploadingVideo = false;
  double _uploadProgress = 0.0;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: _quickDraft?['name'] ?? '');
    _descriptionController = TextEditingController(text: _quickDraft?['description'] ?? '');
    _selectedMuscleGroupId = _quickDraft?['muscleGroupId'] ?? widget.initialMuscleGroupId;
    _videoMode = _quickDraft?['videoMode'] ?? 0;
    _videoUrl = _quickDraft?['videoUrl'] ?? '';

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final routinesProv = context.read<RoutinesProvider>();
      if (_selectedMuscleGroupId == null && routinesProv.muscleGroups.isNotEmpty) {
        setState(() {
          _selectedMuscleGroupId = routinesProv.muscleGroups.first.id;
        });
      }
    });
  }

  @override
  void dispose() {
    if (!_wasSavedSuccessfully) {
      if (_nameController.text.trim().isNotEmpty ||
          _descriptionController.text.trim().isNotEmpty ||
          _videoUrl.trim().isNotEmpty) {
        _quickDraft = {
          'name': _nameController.text,
          'description': _descriptionController.text,
          'muscleGroupId': _selectedMuscleGroupId,
          'videoMode': _videoMode,
          'videoUrl': _videoUrl,
        };
      } else {
        _quickDraft = null;
      }
    }
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _handleSave() async {
    if (!_formKey.currentState!.validate()) return;

    final l10n = context.l10n;
    if (_selectedMuscleGroupId == null) {
      setState(() => _errorMessage = l10n.quickExerciseSelectMuscleError);
      return;
    }

    setState(() {
      _isSaving = true;
      _errorMessage = null;
    });

    String? finalVideoKey;
    String? finalVideoUrl;

    try {
      final auth = context.read<AuthProvider>();
      final currentUser = auth.user;
      final coachId = currentUser?.coachId ?? currentUser?.id ?? 1;
      final isIndependent = isUserIndependent(currentUser);

      if (_videoMode == 0) {
        // Enlace Web (YouTube o URL directa)
        final url = _videoUrl.trim();
        if (url.isNotEmpty) {
          finalVideoKey = url;
          finalVideoUrl = url;
        }
      }

      // 1. Persistir primero el ejercicio en el backend para obtener su ID real
      final userDesc = _descriptionController.text.trim();
      final effectiveStudentId = currentUser?.studentId ?? 0;
      final finalDesc = isIndependent && effectiveStudentId > 0
          ? formatExerciseDescriptionWithStudentId(userDesc, effectiveStudentId)
          : userDesc;

      final provider = context.read<RoutinesProvider>();
      var created = await provider.createCustomExercise(
        _nameController.text.trim(),
        _selectedMuscleGroupId!,
        videoKey: finalVideoKey,
        videoUrl: finalVideoUrl,
        description: finalDesc,
      );

      // 2. Si eligió subir un video local a Cloudflare R2, ahora que existe en BD lo subimos con su ID real
      if (created != null && _videoMode == 1 && _selectedFile != null && _videoBytes != null) {
        if (mounted) {
          setState(() {
            _isUploadingVideo = true;
            _uploadProgress = 0.0;
          });
        }

        final ext = _selectedFile!.name.split('.').last.toLowerCase();
        final contentType = ext == 'mp4'
            ? 'video/mp4'
            : (ext == 'mov' ? 'video/quicktime' : 'video/webm');

        final presign = await StorageService.getPresignedVideoUrl(
          trainerId: coachId,
          exerciseId: created.id,
          fileName: _selectedFile!.name,
          contentType: contentType,
          userId: currentUser?.id,
        );

        final uploadUrl = presign['uploadUrl'] ?? presign['url'] ?? '';
        final videoKey = (presign['key'] ?? presign['videoKey'] ?? '') as String;

        await StorageService.uploadVideoBytes(
          uploadUrl: uploadUrl,
          bytes: _videoBytes!,
          contentType: contentType,
          onProgress: (sent, total) {
            if (total > 0 && mounted) {
              setState(() {
                _uploadProgress = sent / total;
              });
            }
          },
        );

        StorageService.invalidateDownloadUrlCache(videoKey);

        await RoutineService.updateExercise(
          created.id,
          {
            'coachId': created.coachId ?? coachId,
            'name': _nameController.text.trim(),
            'description': finalDesc,
            'muscleGroupId': _selectedMuscleGroupId!,
            'videoKey': videoKey,
            'videoUrl': videoKey,
            'isCustom': true,
          },
          userId: currentUser?.id,
        );

        created = created.copyWith(videoKey: videoKey, videoUrl: videoKey);
        await provider.loadExercisesForMuscleGroup(_selectedMuscleGroupId!);
      }

      if (mounted) {
        if (created != null) {
          _wasSavedSuccessfully = true;
          _quickDraft = null;
          Navigator.of(context).pop(created);
        } else {
          setState(() {
            _errorMessage = l10n.quickExerciseCreateError;
          });
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = l10n.quickExerciseCreateErrorDetail(e.toString());
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
          _isUploadingVideo = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final routinesProv = context.watch<RoutinesProvider>();
    final muscleGroups = routinesProv.muscleGroups;

    return Dialog(
      backgroundColor: const Color(0xFF18181B),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: AppTheme.border),
      ),
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.88,
          maxWidth: 480,
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Título y Descripción
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          l10n.quickExerciseTitle,
                          style: const TextStyle(
                            fontFamily: 'BebasNeue',
                            fontSize: 24,
                            color: Colors.white,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.white60, size: 20),
                        onPressed: (_isSaving || _isUploadingVideo)
                            ? null
                            : () => Navigator.of(context).pop(),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l10n.quickExerciseSubtitle,
                    style: const TextStyle(fontSize: 12, color: Colors.white54),
                  ),
                  const SizedBox(height: 18),

                  // 1. Selector de Grupo Muscular
                  Text(
                    l10n.quickExerciseMuscleGroupLabel,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 6),
                  DropdownButtonFormField<int>(
                    isExpanded: true,
                    initialValue: _selectedMuscleGroupId,
                    items: muscleGroups
                        .map((m) => DropdownMenuItem<int>(
                              value: m.id,
                              child: Text(
                                m.name,
                                style: const TextStyle(fontSize: 13, color: Colors.white),
                              ),
                            ))
                        .toList(),
                    onChanged: (_isSaving || _isUploadingVideo)
                        ? null
                        : (val) {
                            setState(() {
                              _selectedMuscleGroupId = val;
                            });
                          },
                    decoration: InputDecoration(
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      filled: true,
                      fillColor: const Color(0xFF141416),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: AppTheme.border),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: AppTheme.border),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: AppTheme.primary),
                      ),
                    ),
                    dropdownColor: const Color(0xFF222224),
                  ),
                  const SizedBox(height: 14),

                  // 2. Nombre del Ejercicio
                  Text(
                    l10n.quickExerciseNameLabel,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: _nameController,
                    enabled: !_isSaving && !_isUploadingVideo,
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                    maxLength: 80,
                    decoration: InputDecoration(
                      hintText: l10n.quickExerciseNameHint,
                      hintStyle: const TextStyle(color: Colors.grey, fontSize: 12),
                      counterText: '',
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      filled: true,
                      fillColor: const Color(0xFF141416),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: AppTheme.border),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: AppTheme.border),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: AppTheme.primary),
                      ),
                    ),
                    validator: (val) {
                      if (val == null || val.trim().isEmpty) {
                        return l10n.quickExerciseNameRequired;
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),

                  // 2.5 Descripción (Opcional)
                  Text(
                    l10n.quickExerciseDescLabel,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: _descriptionController,
                    enabled: !_isSaving && !_isUploadingVideo,
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                    maxLength: 150,
                    decoration: InputDecoration(
                      hintText: l10n.quickExerciseDescHint,
                      hintStyle: const TextStyle(color: Colors.grey, fontSize: 12),
                      counterText: '',
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      filled: true,
                      fillColor: const Color(0xFF141416),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: AppTheme.border),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: AppTheme.border),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: AppTheme.primary),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),

                  // 3. Selector de Video Demostrativo (Pestañas Enlace Web / Subir Video)
                  ExerciseVideoSelector(
                    videoMode: _videoMode,
                    onVideoModeChanged: (m) => setState(() => _videoMode = m),
                    videoUrl: _videoUrl,
                    onVideoUrlChanged: (u) => setState(() => _videoUrl = u),
                    selectedFile: _selectedFile,
                    onFileSelected: (f) => setState(() => _selectedFile = f),
                    onBytesSelected: (b) => setState(() => _videoBytes = b),
                    isUploading: _isUploadingVideo,
                    uploadProgress: _uploadProgress,
                    disabled: _isSaving,
                  ),

                  // Mensaje de Error
                  if (_errorMessage != null) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.red.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.error_outline, color: Colors.redAccent, size: 16),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _errorMessage!,
                              style: const TextStyle(color: Colors.redAccent, fontSize: 11),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],

                  const SizedBox(height: 20),

                  // Botones de Acción
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: (_isSaving || _isUploadingVideo)
                            ? null
                            : () => Navigator.of(context).pop(),
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.white70,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        ),
                        child: Text(l10n.commonCancel),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: (_isSaving || _isUploadingVideo) ? null : _handleSave,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.primary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: _isSaving || _isUploadingVideo
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : Text(
                                l10n.quickExerciseSaveButton,
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

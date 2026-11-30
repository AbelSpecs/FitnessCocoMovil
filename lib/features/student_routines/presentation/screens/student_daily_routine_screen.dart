import 'package:pyrosfitmovil/core/widgets/pyros_pull_to_refresh.dart';
import 'package:pyrosfitmovil/core/widgets/expandable_text.dart';
import 'package:pyrosfitmovil/core/extensions/l10n_extension.dart';
import 'package:pyrosfitmovil/core/utils/exercise_filter.dart';
import 'package:pyrosfitmovil/features/auth/presentation/controllers/auth_provider.dart';
import 'package:pyrosfitmovil/features/student_routines/presentation/widgets/add_student_daily_exercise_sheet.dart';
import 'package:pyrosfitmovil/features/exercises/presentation/widgets/exercise_video_modal.dart';
import 'package:pyrosfitmovil/features/exercises/presentation/widgets/video_thumbnail_badge.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:pyrosfitmovil/theme/app_theme.dart';
import 'package:pyrosfitmovil/features/student_routines/presentation/providers/student_routines_provider.dart';
import 'package:pyrosfitmovil/features/dashboard/data/models/dashboard_models.dart';
import 'package:pyrosfitmovil/core/services/streak_service.dart';
import 'package:pyrosfitmovil/core/widgets/rest_timer_widget.dart';
import 'package:pyrosfitmovil/core/utils/time_utils.dart';
import 'package:pyrosfitmovil/core/utils/weight_utils.dart';

class StudentDailyRoutineScreen extends StatefulWidget {
  final int studentId;
  final String dayId;

  const StudentDailyRoutineScreen(
      {super.key, required this.studentId, required this.dayId});

  @override
  State<StudentDailyRoutineScreen> createState() =>
      _StudentDailyRoutineScreenState();
}

class _StudentDailyRoutineScreenState extends State<StudentDailyRoutineScreen> {
  bool _isTimerActive = false;
  bool _isTimerRunning = false;
  int _timerSeconds = 0;
  String? _timerLabel;
  int _timerKey = 0;

  void _startRestTimer(String rawRestTime, String label) {
    final seconds = parseRestTimeToSeconds(rawRestTime);
    final actualSeconds = seconds > 0 ? seconds : 60;

    // Si ya existe un cronómetro activo o visible, cerrarlo primero para garantizar una única instancia
    if (_isTimerActive) {
      _closeRestTimer();
      // Desmontar completamente la instancia anterior antes de montar la nueva
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        setState(() {
          _timerSeconds = actualSeconds;
          _timerLabel = label;
          _timerKey++;
          _isTimerActive = true;
          _isTimerRunning = true;
        });
      });
    } else {
      setState(() {
        _timerSeconds = actualSeconds;
        _timerLabel = label;
        _timerKey++;
        _isTimerActive = true;
        _isTimerRunning = true;
      });
    }
  }

  void _handleTimerFinish() {
    setState(() {
      _isTimerRunning = false;
    });
    if (mounted) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.timer_off_outlined, color: Colors.white, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  context.l10n.dailyRoutineRestFinished,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
              ),
            ],
          ),
          backgroundColor: const Color(0xFF10B981),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  void _handleTimerRestart() {
    setState(() {
      _isTimerRunning = true;
    });
  }

  void _closeRestTimer() {
    setState(() {
      _isTimerActive = false;
      _isTimerRunning = false;
    });
  }
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context
          .read<StudentRoutinesProvider>()
          .fetchDailyExercises(widget.studentId, widget.dayId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final localeCode = Localizations.localeOf(context).languageCode;
    final provider = context.watch<StudentRoutinesProvider>();
    final auth = context.watch<AuthProvider>();
    final isIndependent = isUserIndependent(auth.user);
    final theme = Theme.of(context);
    final exercises = provider.dailyExercises;

    // Calcular info del día
    final isRest = exercises.isEmpty;
    final date = DateTime.tryParse(widget.dayId) ?? DateTime.now();
    final dayName = DateFormat('EEEE', localeCode).format(date);
    final muscleGroup = isRest ? l10n.dashboardRestDay : getMuscleGroupsTitle(exercises);

    return context.pyrosStyles.buildMeshBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go('/rutina/${widget.studentId}'),
          ),
          title:
              Text(l10n.dailyRoutineBackToWeek, style: const TextStyle(fontSize: 14)),
        ),
        body: provider.isLoading
            ? const Center(child: CircularProgressIndicator())
            : LayoutBuilder(
                builder: (context, constraints) {
                  return SizedBox.expand(
                    child: Stack(
                      children: [
                    Positioned.fill(
                      child: PyrosPullToRefresh(
                        onRefresh: () async {
                          await context
                              .read<StudentRoutinesProvider>()
                              .fetchDailyExercises(widget.studentId, widget.dayId);
                        },
                        child: SingleChildScrollView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Hero Header
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                            colors: [Colors.transparent, Color(0xFF151518)]),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: AppTheme.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            dayName.toUpperCase(),
                            style: const TextStyle(
                              fontSize: 10,
                              letterSpacing: 3.0,
                              color: AppTheme.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            muscleGroup,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontFamily: 'BebasNeue',
                              fontSize: 32,
                              height: 1.05,
                              letterSpacing: 0.5,
                              wordSpacing: 1.5,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              if (!isRest)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color:
                                        theme.colorScheme.surfaceContainerHighest,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    l10n.dailyRoutineExercisesCount(exercises.length),
                                    style: const TextStyle(
                                        fontSize: 12, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              if (isIndependent) ...[
                                if (!isRest) const SizedBox(width: 8),
                                ElevatedButton.icon(
                                  onPressed: () {
                                    AddStudentDailyExerciseSheet.show(
                                      context,
                                      studentId: widget.studentId,
                                      scheduledDate: widget.dayId,
                                      existingExercises: exercises,
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppTheme.primary,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                  ),
                                  icon: const Icon(Icons.add, size: 16),
                                  label: Text(l10n.dailyRoutineAddExercise, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                                ),
                              ],
                            ],
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    if (isRest)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(48),
                        decoration: BoxDecoration(
                          color: AppTheme.card,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: AppTheme.border),
                        ),
                        child: Column(
                          children: [
                            const Text('🌿', style: TextStyle(fontSize: 72)),
                            const SizedBox(height: 16),
                            Text(
                              l10n.dashboardRestDay,
                              style: const TextStyle(
                                  fontFamily: 'BebasNeue', fontSize: 26, wordSpacing: 1.5),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              l10n.dailyRoutineRestMessage,
                              textAlign: TextAlign.center,
                              style: const TextStyle(color: Colors.grey),
                            ),
                            if (isIndependent) ...[
                              const SizedBox(height: 20),
                              ElevatedButton.icon(
                                onPressed: () {
                                  AddStudentDailyExerciseSheet.show(
                                    context,
                                    studentId: widget.studentId,
                                    scheduledDate: widget.dayId,
                                    existingExercises: exercises,
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppTheme.primary,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                ),
                                icon: const Icon(Icons.add, size: 18),
                                label: Text(
                                  l10n.dailyRoutineAddExerciseToday,
                                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ],
                        ),
                      )
                    else
                      ...exercises.asMap().entries.expand((entry) {
                        final i = entry.key;
                        final ex = entry.value;
                        final prevEx = i > 0 ? exercises[i - 1] : null;
                        final isNewSuperSetBlock = (ex.superSetTag != null &&
                            ex.superSetTag!.trim().isNotEmpty &&
                            (prevEx == null || (prevEx.superSetTag ?? '').trim().toUpperCase() != ex.superSetTag!.trim().toUpperCase()));

                        return [
                          if (isNewSuperSetBlock)
                            Container(
                              margin: EdgeInsets.only(top: i > 0 ? 16 : 0, bottom: 8),
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF59E0B).withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: const Color(0xFFF59E0B).withValues(alpha: 0.35),
                                ),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.link_rounded, color: Color(0xFFF59E0B), size: 18),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          l10n.dailyRoutineSupersetHeader(ex.superSetTag!.trim().toUpperCase()),
                                          style: const TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFFF59E0B),
                                            letterSpacing: 0.5,
                                          ),
                                        ),
                                        const SizedBox(height: 1),
                                        Text(
                                          l10n.dailyRoutineSupersetSubtitle,
                                          style: TextStyle(
                                            fontSize: 11,
                                            color: Colors.white.withValues(alpha: 0.7),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: Colors.black38,
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(color: const Color(0xFFF59E0B).withValues(alpha: 0.3)),
                                    ),
                                    child: Text(
                                      l10n.dailyRoutineSupersetSingleRest,
                                      style: const TextStyle(
                                        fontSize: 9,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFFF59E0B),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          _ExerciseRow(
                            exercise: ex,
                            index: i + 1,
                            allExercises: exercises,
                            isRestTimerRunning: _isTimerRunning,
                            onStartTimer: _startRestTimer,
                          ),
                        ];
                      }),
                  ],
                ),
              ),
                      ),
                    ),
                    if (_isTimerActive && _timerSeconds > 0)
                      RestTimerWidget(
                        key: ValueKey('rest_timer_$_timerKey'),
                        seconds: _timerSeconds,
                        label: _timerLabel,
                        maxWidth: constraints.maxWidth,
                        maxHeight: constraints.maxHeight,
                        onClose: _closeRestTimer,
                        onFinished: _handleTimerFinish,
                        onRestart: _handleTimerRestart,
                      ),
                  ],
                ),
              );
            },
          ),
      ),
    );
  }
}

class _ExerciseRow extends StatefulWidget {
  final GetDailyStudentExerciseDto exercise;
  final int index;
  final List<GetDailyStudentExerciseDto>? allExercises;
  final bool isRestTimerRunning;
  final void Function(String restTime, String label)? onStartTimer;

  const _ExerciseRow({
    required this.exercise,
    required this.index,
    this.allExercises,
    this.isRestTimerRunning = false,
    this.onStartTimer,
  });

  @override
  State<_ExerciseRow> createState() => _ExerciseRowState();
}

class _ExerciseRowState extends State<_ExerciseRow> {
  bool _expanded = false;
  late TextEditingController _notesController;
  // Local state for sets to avoid full rebuilds on every check
  late List<bool> _setsCompleted;
  bool _isDone = false;
  bool _isSaving = false;

  List<GetDailyStudentExerciseDto> get _superSetGroup {
    final tag = (widget.exercise.superSetTag ?? '').trim().toUpperCase();
    if (tag.isEmpty || widget.allExercises == null) return [];
    final group = widget.allExercises!
        .where((item) => (item.superSetTag ?? '').trim().toUpperCase() == tag)
        .toList();
    group.sort((a, b) => (a.superSetOrder ?? 0).compareTo(b.superSetOrder ?? 0));
    return group;
  }

  bool get _isSuperSet => _superSetGroup.length > 1;
  int get _groupIndex =>
      _superSetGroup.indexWhere((item) => item.id == widget.exercise.id);
  bool get _isFirstInSuperSet => _isSuperSet && _groupIndex == 0;
  bool get _isLastInSuperSet =>
      _isSuperSet && _groupIndex == _superSetGroup.length - 1;
  GetDailyStudentExerciseDto? get _nextExerciseInSuperSet =>
      _isSuperSet && _groupIndex >= 0 && _groupIndex < _superSetGroup.length - 1
          ? _superSetGroup[_groupIndex + 1]
          : null;

  String get _combinedRestTime {
    if (!_isSuperSet) {
      return widget.exercise.dailyExerciseSets.isNotEmpty
          ? widget.exercise.dailyExerciseSets.first.restTime
          : '60';
    }
    for (final e in _superSetGroup) {
      if (e.dailyExerciseSets.isNotEmpty &&
          e.dailyExerciseSets.first.restTime.trim().isNotEmpty &&
          e.dailyExerciseSets.first.restTime != '0') {
        return e.dailyExerciseSets.first.restTime;
      }
    }
    return widget.exercise.dailyExerciseSets.isNotEmpty
        ? widget.exercise.dailyExerciseSets.first.restTime
        : '60';
  }

  List<GetDailyExerciseSetsDto> get _sortedSets {
    final list = [...widget.exercise.dailyExerciseSets];
    list.sort((a, b) =>
        (int.tryParse(a.setNumber) ?? 0).compareTo(int.tryParse(b.setNumber) ?? 0));
    return list.reversed.toList();
  }

  @override
  void initState() {
    super.initState();
    _isDone = widget.exercise.isCompleted;
    _notesController =
        TextEditingController(text: widget.exercise.studentNotes);
    _setsCompleted =
        _sortedSets.map((s) => s.isAchieved).toList();
  }

  @override
  void didUpdateWidget(covariant _ExerciseRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    _isDone = widget.exercise.isCompleted;
    _notesController.text = widget.exercise.studentNotes;
    _setsCompleted =
        _sortedSets.map((s) => s.isAchieved).toList();
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _completeExercise() async {
    setState(() {
      _isSaving = true;
    });
    final provider = context.read<StudentRoutinesProvider>();
    final success = await provider.completeExercise(
        widget.exercise.id, _notesController.text);
    if (mounted) {
      setState(() {
        _isSaving = false;
        if (success) {
          _isDone = true;
          _expanded = false;
        }
      });
      if (success) {
        // Verificar si todos los ejercicios de la rutina diaria están completados
        final currentExercises = provider.dailyExercises;
        final allCompleted = currentExercises.isNotEmpty &&
            currentExercises.every((item) =>
                item.id == widget.exercise.id ? true : item.isCompleted);

        if (allCompleted) {
          // Formatear fecha localmente sin desfases de UTC
          final rawDate = widget.exercise.scheduledDate;
          final dateStr = rawDate.isNotEmpty
              ? (rawDate.contains('T') ? rawDate.split('T')[0] : rawDate)
              : DateFormat('yyyy-MM-dd').format(DateTime.now());
          final isoActivityDate = '${dateStr}T12:00:00Z';

          try {
            await StreakService.postWorkoutCompleted(
              widget.exercise.studentId,
              isoActivityDate,
            );
          } catch (_) {}

          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Row(
                  children: [
                    const Icon(Icons.local_fire_department, color: Colors.white, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        context.l10n.dailyRoutineAllCompleted,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                backgroundColor: const Color(0xFF10B981),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                duration: const Duration(seconds: 4),
              ),
            );
          }
        } else {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Row(
                  children: [
                    const Icon(Icons.check_circle, color: Colors.white, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        context.l10n.dailyRoutineExerciseCompleted,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                backgroundColor: const Color(0xFF10B981),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            );
          }
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  const Icon(Icons.error_outline, color: Colors.white, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      context.l10n.dailyRoutineExerciseCompleteError,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              backgroundColor: Colors.red.shade800,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              duration: const Duration(seconds: 3),
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isDone = _isDone;

    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      color: AppTheme.card.withValues(alpha: 0.15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: _isSuperSet
              ? const Color(0xFFF59E0B).withValues(alpha: 0.4)
              : AppTheme.border.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () {
              setState(() {
                _expanded = !_expanded;
              });
            },
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: isDone
                          ? Colors.green
                          : _isSuperSet
                              ? const Color(0xFFF59E0B).withValues(alpha: 0.25)
                              : AppTheme.primary,
                      borderRadius: BorderRadius.circular(12),
                      border: _isSuperSet && !isDone
                          ? Border.all(color: const Color(0xFFF59E0B).withValues(alpha: 0.6))
                          : null,
                    ),
                    alignment: Alignment.center,
                    child: isDone
                        ? const Icon(Icons.check_circle, color: Colors.white)
                        : Text(
                            '${widget.index}',
                            style: const TextStyle(
                              fontFamily: 'BebasNeue',
                              fontSize: 24,
                              color: Colors.white,
                            ),
                          ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (_isSuperSet) ...[
                          Wrap(
                            spacing: 6,
                            runSpacing: 4,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF59E0B).withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(color: const Color(0xFFF59E0B).withValues(alpha: 0.4)),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.link_rounded, size: 12, color: Color(0xFFF59E0B)),
                                    const SizedBox(width: 4),
                                    Text(
                                      l10n.dailyRoutineSupersetBadge(
                                        widget.exercise.superSetTag ?? '',
                                        widget.exercise.superSetOrder ?? 1,
                                        _superSetGroup.length,
                                      ),
                                      style: const TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFFF59E0B),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (_isFirstInSuperSet)
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: Colors.white10,
                                    borderRadius: BorderRadius.circular(4),
                                    border: Border.all(color: const Color(0xFFF59E0B).withValues(alpha: 0.3)),
                                  ),
                                  child: Text(
                                    l10n.dailyRoutineSupersetFirst,
                                    style: const TextStyle(fontSize: 9, color: Color(0xFFFDE68A)),
                                  ),
                                ),
                              if (_isLastInSuperSet)
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: Colors.teal.withValues(alpha: 0.15),
                                    borderRadius: BorderRadius.circular(4),
                                    border: Border.all(color: Colors.tealAccent.withValues(alpha: 0.4)),
                                  ),
                                  child: Text(
                                    l10n.dailyRoutineSupersetLast,
                                    style: const TextStyle(fontSize: 9, color: Colors.tealAccent, fontWeight: FontWeight.bold),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 4),
                        ],
                        Text(
                          widget.exercise.exerciseName,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: 'BebasNeue',
                            fontSize: 20,
                            height: 1.15,
                            letterSpacing: 0.5,
                            wordSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        if (widget.exercise.coachNotes.isNotEmpty)
                          Row(
                            children: [
                              const Icon(Icons.notes,
                                  size: 14, color: Colors.grey),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  widget.exercise.coachNotes,
                                  style: const TextStyle(
                                      color: Colors.grey, fontSize: 12),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          )
                        else
                          Text(
                            l10n.dailyRoutineSetsCount(widget.exercise.dailyExerciseSets.length),
                            style: const TextStyle(
                                color: Colors.grey, fontSize: 12),
                          ),
                      ],
                    ),
                  ),
                  if (widget.exercise.hasVideo)
                    GestureDetector(
                      onTap: () {
                        ExerciseVideoModal.show(
                          context,
                          widget.exercise.toExerciseModel(),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        margin: const EdgeInsets.only(right: 6),
                        decoration: BoxDecoration(
                          color: AppTheme.primary.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: AppTheme.primary.withValues(alpha: 0.45),
                          ),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.play_circle_fill_rounded, size: 14, color: AppTheme.primary),
                            SizedBox(width: 4),
                            Text(
                              'Video',
                              style: TextStyle(
                                color: AppTheme.primary,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  Icon(
                    _expanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: Colors.grey,
                  ),
                ],
              ),
            ),
          ),

          // Expanded Content
          AnimatedCrossFade(
            firstChild: const SizedBox(width: double.infinity, height: 0),
            secondChild: Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Divider(color: AppTheme.border),
                  const SizedBox(height: 12),

                  // Miniatura interactiva de video si está disponible (como en la web)
                  if (widget.exercise.hasVideo) ...[
                    GestureDetector(
                      onTap: () {
                        ExerciseVideoModal.show(
                          context,
                          widget.exercise.toExerciseModel(),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: AppTheme.border.withValues(alpha: 0.7),
                          ),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Stack(
                          children: [
                            VideoThumbnailBadge(
                              videoKey: widget.exercise.videoKey,
                              videoUrl: widget.exercise.videoUrl,
                              height: 140,
                              width: double.infinity,
                              onTap: () {
                                ExerciseVideoModal.show(
                                  context,
                                  widget.exercise.toExerciseModel(),
                                );
                              },
                            ),
                            Positioned(
                              left: 0,
                              right: 0,
                              bottom: 0,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.transparent,
                                      Colors.black.withValues(alpha: 0.85),
                                      Colors.black.withValues(alpha: 0.95),
                                    ],
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.play_circle_fill_rounded,
                                      color: AppTheme.primary,
                                      size: 16,
                                    ),
                                    const SizedBox(width: 6),
                                    Expanded(
                                      child: Text(
                                        l10n.dailyRoutineWatchTechnique(widget.exercise.exerciseName),
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                      decoration: BoxDecoration(
                                        color: AppTheme.primary,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        l10n.commonPlay,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                  ],

                  // Notas del coach enteras si existen (expandibles con espaciado correcto)
                  if (widget.exercise.coachNotes.isNotEmpty) ...[
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTheme.primary.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(10),
                        border:
                            Border.all(color: AppTheme.primary.withValues(alpha: 0.25)),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.format_quote_rounded,
                              color: AppTheme.primary, size: 16),
                          const SizedBox(width: 8),
                          Expanded(
                            child: ExpandableText(
                              text: widget.exercise.coachNotes,
                              maxLines: 2,
                              buttonColor: AppTheme.primary,
                              style: const TextStyle(
                                  color: Colors.white70, fontSize: 13, height: 1.35),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],


                  const SizedBox(height: 8),

                  // Filas de series ordenadas por setNumber
                  ..._sortedSets.asMap().entries.map((entry) {
                    final idx = entry.key;
                    final set = entry.value;
                    final checked = idx < _setsCompleted.length ? _setsCompleted[idx] : false;

                    bool isLocked = false;
                    String lockReason = '';

                    if (_isSuperSet) {
                      // Regla 1: Series anteriores en este mismo ejercicio deben estar completadas
                      final prevSetsInCurrent = _setsCompleted.sublist(0, idx);
                      if (!prevSetsInCurrent.every((achieved) => achieved)) {
                        isLocked = true;
                        lockReason = l10n.dailyRoutineLockPrevSet;
                      }

                      // Regla 2: Los ejercicios anteriores de la combinación deben haber completado esta misma serie
                      if (!isLocked) {
                        final priorExercises = _superSetGroup.sublist(0, _groupIndex);
                        for (final priorEx in priorExercises) {
                          final priorSorted = ([...priorEx.dailyExerciseSets]..sort(
                            (a, b) => (int.tryParse(a.setNumber) ?? 0).compareTo(int.tryParse(b.setNumber) ?? 0),
                          )).reversed.toList();
                          if (idx < priorSorted.length) {
                            final targetPriorSet = priorSorted[idx];
                            if (!targetPriorSet.isAchieved) {
                              isLocked = true;
                              lockReason = l10n.dailyRoutineLockPriorExercise(idx + 1, priorEx.exerciseName);
                              break;
                            }
                          }
                        }
                      }

                      // Regla 3: Si idx > 0, los ejercicios posteriores deben haber completado la ronda anterior (idx - 1)
                      if (!isLocked && idx > 0) {
                        final laterExercises = _superSetGroup.sublist(_groupIndex + 1);
                        for (final laterEx in laterExercises) {
                          final laterSorted = ([...laterEx.dailyExerciseSets]..sort(
                            (a, b) => (int.tryParse(a.setNumber) ?? 0).compareTo(int.tryParse(b.setNumber) ?? 0),
                          )).reversed.toList();
                          if (idx - 1 < laterSorted.length) {
                            final targetPrevSet = laterSorted[idx - 1];
                            if (!targetPrevSet.isAchieved) {
                              isLocked = true;
                              lockReason = l10n.dailyRoutineLockPrevRound(laterEx.exerciseName, idx + 1);
                              break;
                            }
                          }
                        }
                      }
                    } else {
                      // Ejercicio estándar individual
                      isLocked = idx > 0 &&
                          !_setsCompleted.sublist(0, idx).every((achieved) => achieved);
                      if (isLocked) {
                        lockReason = l10n.dailyRoutineLockStandard;
                      }
                    }

                    return _SetRow(
                      index: idx,
                      set: set,
                      isChecked: checked,
                      isLocked: isLocked,
                      lockReason: lockReason,
                      isSuperSet: _isSuperSet,
                      isLastInSuperSet: _isLastInSuperSet,
                      nextExerciseName: _nextExerciseInSuperSet?.exerciseName,
                      nextExerciseOrder: _nextExerciseInSuperSet?.superSetOrder,
                      combinedRestTime: _combinedRestTime,
                      isRestTimerRunning: widget.isRestTimerRunning,
                      onStartTimer: () {
                        final effectiveRest = _isSuperSet ? _combinedRestTime : set.restTime;
                        final timerLabel = _isSuperSet
                            ? l10n.dailyRoutineTimerCombinedLabel('${idx + 1}')
                            : l10n.dailyRoutineTimerSetLabel(widget.exercise.exerciseName, '${idx + 1}');
                        widget.onStartTimer?.call(effectiveRest, timerLabel);
                      },
                      onToggle: (val, actualReps, actualWeight) async {
                        // Las series marcadas como completadas no se deben poder volver a desmarcar
                        if (!val) {
                          return;
                        }

                        setState(() {
                          if (idx < _setsCompleted.length) {
                            _setsCompleted[idx] = true;
                          }
                        });

                        if (val) {
                          // Si es ejercicio combinado y NO es el último: pasar directo sin descanso
                          if (_isSuperSet && !_isLastInSuperSet) {
                            if (mounted) {
                              ScaffoldMessenger.of(context).hideCurrentSnackBar();
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Row(
                                    children: [
                                      const Icon(Icons.bolt, color: Colors.amber, size: 20),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Text(
                                          _nextExerciseInSuperSet != null
                                              ? l10n.dailyRoutineSupersetNextNamed(
                                                  _nextExerciseInSuperSet!.exerciseName,
                                                  _nextExerciseInSuperSet!.superSetOrder != null
                                                      ? l10n.dailyRoutineSupersetExerciseOrder(_nextExerciseInSuperSet!.superSetOrder!)
                                                      : l10n.dailyRoutineSupersetNextWord,
                                                )
                                              : l10n.dailyRoutineSupersetNextGeneric,
                                          style: const TextStyle(fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                    ],
                                  ),
                                  backgroundColor: const Color(0xFF1E1E24),
                                  behavior: SnackBarBehavior.floating,
                                  duration: const Duration(seconds: 3),
                                ),
                              );
                            }
                          } else {
                            // Ejercicio normal O último de la combinación: iniciar cronómetro
                            final effectiveRest = _isSuperSet ? _combinedRestTime : set.restTime;
                            final restSec = parseRestTimeToSeconds(effectiveRest);
                            if (restSec > 0) {
                              final timerLabel = _isSuperSet
                                  ? l10n.dailyRoutineTimerCombinedLabel(set.setNumber)
                                  : l10n.dailyRoutineTimerSetLabel(widget.exercise.exerciseName, set.setNumber);
                              widget.onStartTimer?.call(effectiveRest, timerLabel);
                              if (_isSuperSet && mounted) {
                                ScaffoldMessenger.of(context).hideCurrentSnackBar();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Row(
                                      children: [
                                        const Icon(Icons.local_fire_department, color: Colors.amber, size: 20),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            l10n.dailyRoutineSupersetRoundDone(restSec),
                                            style: const TextStyle(fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                      ],
                                    ),
                                    backgroundColor: const Color(0xFF10B981),
                                    behavior: SnackBarBehavior.floating,
                                    duration: const Duration(seconds: 3),
                                  ),
                                );
                              }
                            }
                          }
                        }

                        final provider = context.read<StudentRoutinesProvider>();
                        final success = await provider.completeExerciseSet(
                            set, val, actualReps, actualWeight);
                        if (!success) {
                          if (mounted) {
                            setState(() {
                              _setsCompleted[idx] = !val;
                            });
                            if (!context.mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(context.l10n.dailyRoutineSetUpdateError)),
                            );
                          }
                        }
                      },
                    );
                  }),

                  const SizedBox(height: 16),

                  // Notas del estudiante
                  Text(l10n.dailyRoutineNotesHeader,
                      style: const TextStyle(
                          fontSize: 10,
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _notesController,
                    maxLines: 2,
                    decoration: InputDecoration(
                      hintText: l10n.dailyRoutineNotesHint,
                      filled: true,
                      fillColor: Colors.black26,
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
                    enabled: !isDone,
                  ),

                  const SizedBox(height: 16),

                  // Botón de guardar
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed:
                          (_isSaving || isDone || widget.isRestTimerRunning) ? null : _completeExercise,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: (!isDone && widget.isRestTimerRunning)
                            ? AppTheme.primary.withValues(alpha: 0.4)
                            : (isDone
                                ? Colors.grey.withValues(alpha: 0.3)
                                : AppTheme.primary),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: _isSaving
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                  color: Colors.white, strokeWidth: 2))
                          : Text(
                              (!isDone && widget.isRestTimerRunning)
                                  ? l10n.dailyRoutineRestInProgress
                                  : (isDone ? l10n.commonCompleted : l10n.dailyRoutineFinishExercise),
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                    ),
                  ),
                ],
              ),
            ),
            crossFadeState: _expanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 300),
          ),
        ],
      ),
    );
  }
}

class _SetRow extends StatefulWidget {
  final int index;
  final GetDailyExerciseSetsDto set;
  final bool isChecked;
  final bool isLocked;
  final String lockReason;
  final bool isSuperSet;
  final bool isLastInSuperSet;
  final String? nextExerciseName;
  final int? nextExerciseOrder;
  final String combinedRestTime;
  final bool isRestTimerRunning;
  final void Function(bool, int?, int?) onToggle;
  final VoidCallback? onStartTimer;

  const _SetRow({
    required this.index,
    required this.set,
    required this.isChecked,
    this.isLocked = false,
    this.lockReason = '',
    this.isSuperSet = false,
    this.isLastInSuperSet = false,
    this.nextExerciseName,
    this.nextExerciseOrder,
    this.combinedRestTime = '60',
    this.isRestTimerRunning = false,
    required this.onToggle,
    this.onStartTimer,
  });

  @override
  State<_SetRow> createState() => _SetRowState();
}

class _SetRowState extends State<_SetRow> {
  late TextEditingController _repsController;
  late TextEditingController _weightController;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _repsController = TextEditingController(
      text: widget.set.actualReps != null
          ? widget.set.actualReps.toString()
          : (widget.isChecked ? widget.set.targetReps : ""),
    );
    _weightController = TextEditingController(
      text: widget.set.actualWeight != null
          ? widget.set.actualWeight.toString()
          : (widget.isChecked ? widget.set.targetWeight : ""),
    );
  }

  @override
  void didUpdateWidget(covariant _SetRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.set.id != oldWidget.set.id ||
        widget.set.actualReps != oldWidget.set.actualReps ||
        widget.set.actualWeight != oldWidget.set.actualWeight ||
        widget.isChecked != oldWidget.isChecked) {
      if (widget.set.actualReps != null) {
        _repsController.text = widget.set.actualReps.toString();
      } else if (widget.isChecked && _repsController.text.isEmpty) {
        _repsController.text = widget.set.targetReps;
      }

      if (widget.set.actualWeight != null) {
        _weightController.text = widget.set.actualWeight.toString();
      } else if (widget.isChecked && _weightController.text.isEmpty) {
        _weightController.text = widget.set.targetWeight;
      }
    }
  }

  @override
  void dispose() {
    _repsController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final checked = widget.isChecked;
    final isLocked = widget.isLocked;

    return Opacity(
      opacity: isLocked ? 0.6 : 1.0,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: checked
              ? Colors.green.withValues(alpha: 0.1)
              : (isLocked
                  ? Colors.black.withValues(alpha: 0.05)
                  : Colors.black12),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: checked
                ? Colors.green.withValues(alpha: 0.3)
                : (isLocked ? Colors.white12 : Colors.white24),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  l10n.dailyRoutineSetNumber(widget.index + 1),
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 14),
                ),
                if (isLocked) ...[
                  const SizedBox(width: 6),
                  Tooltip(
                    message: widget.lockReason.isNotEmpty
                        ? widget.lockReason
                        : l10n.dailyRoutineSetLockedTooltip,
                    child: const Icon(Icons.lock_outline,
                        size: 14, color: Colors.white54),
                  ),
                ],
                const Spacer(),
                if (widget.isSuperSet && !widget.isLastInSuperSet) ...[
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF59E0B).withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: const Color(0xFFF59E0B).withValues(alpha: 0.4)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.bolt, size: 11, color: Color(0xFFF59E0B)),
                        const SizedBox(width: 3),
                        Text(
                          l10n.dailyRoutineSetDirect,
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFF59E0B),
                          ),
                        ),
                      ],
                    ),
                  ),
                ] else if (widget.isSuperSet && widget.isLastInSuperSet) ...[
                  Builder(
                    builder: (context) {
                      final restSec = parseRestTimeToSeconds(widget.combinedRestTime);
                      return GestureDetector(
                        onTap: (widget.isRestTimerRunning || isLocked)
                            ? null
                            : widget.onStartTimer,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
                          decoration: BoxDecoration(
                            color: (widget.isRestTimerRunning || isLocked)
                                ? Colors.white10
                                : Colors.teal.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: (widget.isRestTimerRunning || isLocked)
                                  ? Colors.white24
                                  : Colors.teal.withValues(alpha: 0.4),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.timer_outlined,
                                  size: 11,
                                  color: (widget.isRestTimerRunning || isLocked)
                                      ? Colors.white54
                                      : Colors.tealAccent),
                              const SizedBox(width: 3),
                              Text(
                                l10n.dailyRoutineSetSingleRest(restSec),
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: (widget.isRestTimerRunning || isLocked)
                                      ? Colors.white54
                                      : Colors.tealAccent,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ] else if (widget.set.restTime.isNotEmpty) ...[
                  Builder(
                    builder: (context) {
                      final restSec =
                          parseRestTimeToSeconds(widget.set.restTime);
                      if (restSec <= 0) return const SizedBox.shrink();
                      return GestureDetector(
                        onTap: (widget.isRestTimerRunning || isLocked)
                            ? null
                            : widget.onStartTimer,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 7, vertical: 2.5),
                          decoration: BoxDecoration(
                            color: (widget.isRestTimerRunning || isLocked)
                                ? Colors.white10
                                : AppTheme.primary.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: (widget.isRestTimerRunning || isLocked)
                                  ? Colors.white24
                                  : AppTheme.primary.withValues(alpha: 0.4),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.timer_outlined,
                                  size: 11,
                                  color: (widget.isRestTimerRunning || isLocked)
                                      ? Colors.white54
                                      : AppTheme.primary),
                              const SizedBox(width: 3),
                              Text(
                                '${restSec}s',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: (widget.isRestTimerRunning || isLocked)
                                      ? Colors.white54
                                      : AppTheme.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ],
            ),
            const SizedBox(height: 8),
            // Línea dedicada para Repeticiones y Pesos Objetivo (perfecta lectura en modo vertical)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.04),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.flag_outlined,
                    size: 14,
                    color: AppTheme.primaryGlow.withValues(alpha: 0.9),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    l10n.dailyRoutineSetTarget,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: Colors.white.withValues(alpha: 0.7),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      '${widget.set.targetReps} reps • ${formatWeightWithEquivalent(widget.set.targetWeight)}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 0.2,
                      ),
                      overflow: TextOverflow.visible,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.dailyRoutineSetRepsAchieved,
                          style: TextStyle(
                              fontSize: 10,
                              color: Colors.white.withValues(alpha: 0.5))),
                      const SizedBox(height: 4),
                      TextField(
                        controller: _repsController,
                        enabled: !checked && !isLocked,
                        textAlign: TextAlign.center,
                        keyboardType: TextInputType.number,
                        style: TextStyle(
                            color: checked
                                ? Colors.green
                                : (isLocked ? Colors.white38 : Colors.white),
                            fontSize: 14),
                        decoration: InputDecoration(
                          isDense: true,
                          contentPadding:
                              const EdgeInsets.symmetric(vertical: 10),
                          hintText: "Reps",
                          hintStyle: const TextStyle(color: Colors.grey),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide.none),
                          filled: true,
                          fillColor: Colors.white10,
                        ),
                        onChanged: (val) {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.dailyRoutineSetWeightAchieved,
                          style: TextStyle(
                              fontSize: 10,
                              color: Colors.white.withValues(alpha: 0.5))),
                      const SizedBox(height: 4),
                      TextField(
                        controller: _weightController,
                        enabled: !checked && !isLocked,
                        textAlign: TextAlign.center,
                        keyboardType: TextInputType.number,
                        style: TextStyle(
                            color: checked
                                ? Colors.green
                                : (isLocked ? Colors.white38 : Colors.white),
                            fontSize: 14),
                        decoration: InputDecoration(
                          isDense: true,
                          contentPadding:
                              const EdgeInsets.symmetric(vertical: 10),
                          hintText: "Kg",
                          hintStyle: const TextStyle(color: Colors.grey),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide.none),
                          filled: true,
                          fillColor: Colors.white10,
                        ),
                        onChanged: (val) {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Column(
                  children: [
                    Text(l10n.commonDone,
                        style: TextStyle(
                            fontSize: 10,
                            color: Colors.white.withValues(alpha: 0.5))),
                    const SizedBox(height: 4),
                    GestureDetector(
                      onTap: (_isSaving || checked)
                          ? null
                          : () async {
                              if (checked) return;
                              if (isLocked) {
                                ScaffoldMessenger.of(context)
                                    .hideCurrentSnackBar();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      widget.lockReason.isNotEmpty
                                          ? widget.lockReason
                                          : l10n.dailyRoutineSetMustCompletePrev,
                                    ),
                                    duration: const Duration(seconds: 2),
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                                return;
                              }

                              if (!checked && widget.isRestTimerRunning) {
                                ScaffoldMessenger.of(context)
                                    .hideCurrentSnackBar();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      l10n.dailyRoutineSetRestRunningToast,
                                    ),
                                    duration: const Duration(seconds: 2),
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                                return;
                              }
                              final reps =
                                  int.tryParse(_repsController.text) ??
                                      int.tryParse(widget.set.targetReps);
                              final parsedInputW = parseWeightNum(_weightController.text).toInt();
                              final parsedTargetW = parseWeightNum(widget.set.targetWeight).toInt();
                              final weight = parsedInputW > 0 ? parsedInputW : (parsedTargetW > 0 ? parsedTargetW : null);
                              setState(() => _isSaving = true);
                              try {
                                widget.onToggle(true, reps, weight);
                              } finally {
                                if (mounted) setState(() => _isSaving = false);
                              }
                            },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: checked
                              ? Colors.green
                              : (!checked &&
                                      (widget.isRestTimerRunning || isLocked))
                                  ? Colors.white10
                                  : (widget.isSuperSet && !widget.isLastInSuperSet)
                                      ? const Color(0xFFF59E0B).withValues(alpha: 0.2)
                                      : (widget.isSuperSet && widget.isLastInSuperSet)
                                          ? Colors.teal.withValues(alpha: 0.2)
                                          : Colors.transparent,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: checked
                                ? Colors.green
                                : (!checked &&
                                        (widget.isRestTimerRunning || isLocked))
                                    ? Colors.white24
                                    : (widget.isSuperSet && !widget.isLastInSuperSet)
                                        ? const Color(0xFFF59E0B).withValues(alpha: 0.6)
                                        : (widget.isSuperSet && widget.isLastInSuperSet)
                                            ? Colors.tealAccent.withValues(alpha: 0.6)
                                            : Colors.grey,
                          ),
                        ),
                        child: checked
                            ? const Icon(Icons.check,
                                size: 20, color: Colors.white)
                            : isLocked
                                ? const Icon(Icons.lock_outline,
                                    size: 16, color: Colors.white38)
                                : (!checked && widget.isRestTimerRunning)
                                    ? const Icon(Icons.timer_outlined,
                                        size: 16, color: Colors.white38)
                                    : (widget.isSuperSet && !widget.isLastInSuperSet)
                                        ? const Icon(Icons.bolt,
                                            size: 18, color: Color(0xFFF59E0B))
                                        : (widget.isSuperSet && widget.isLastInSuperSet)
                                            ? const Icon(Icons.timer_outlined,
                                                size: 18, color: Colors.tealAccent)
                                            : null,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

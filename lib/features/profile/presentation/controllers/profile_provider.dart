import 'package:pyrosfitmovil/core/services/streak_service.dart';
import 'package:pyrosfitmovil/core/models/coach_profile_model.dart';
import 'package:pyrosfitmovil/features/auth/presentation/controllers/auth_provider.dart';
import 'package:pyrosfitmovil/core/services/storage_service.dart';
import 'package:flutter/material.dart';
import 'package:pyrosfitmovil/core/utils/globals.dart';
import 'package:pyrosfitmovil/core/services/user_service.dart';
import 'package:pyrosfitmovil/core/services/student_service.dart';
import 'package:pyrosfitmovil/core/services/coach_service.dart';
import 'package:pyrosfitmovil/core/services/general_service.dart';
import 'package:pyrosfitmovil/l10n/generated/app_localizations.dart';
import 'package:logger/logger.dart';

final logger = Logger();

class ProfileProvider extends ChangeNotifier {
  bool _isLoading = true;
  bool _isSaving = false;
  bool _isEditing = false;
  bool _isCoach = false;

  Map<String, dynamic>? _userData;
  Map<String, dynamic>? _studentData;
  Map<String, dynamic>? _coachData;
  CoachProfile? _coachProfile;
  int _coachAverageStreak = 0;

  String? _qrBase64;
  String? _urlToShare;

  bool get isLoading => _isLoading;
  bool get isSaving => _isSaving;
  bool get isEditing => _isEditing;
  bool get isCoach => _isCoach;

  Map<String, dynamic>? get userData => _userData;
  Map<String, dynamic>? get studentData => _studentData;
  Map<String, dynamic>? get coachData => _coachData;
  CoachProfile? get coachProfile => _coachProfile;

  int get coachActiveStudents =>
      _coachProfile?.activeStudents ??
      (_coachData?['activeStudents'] as num?)?.toInt() ??
      (_coachData?['totalStudents'] as num?)?.toInt() ??
      (_coachData?['studentsCount'] as num?)?.toInt() ??
      0;

  int get coachTotalRoutines =>
      _coachProfile?.totalRoutinesCreated ??
      (_coachData?['totalRoutinesCreated'] as num?)?.toInt() ??
      (_coachData?['routinesCount'] as num?)?.toInt() ??
      0;

  double get coachAverageRating =>
      _coachProfile?.averageRating ??
      (_coachData?['averageRating'] as num?)?.toDouble() ??
      (_coachData?['rating'] as num?)?.toDouble() ??
      0.0;

    int get coachAverageStreak =>
      _coachProfile?.averageStreak ??
      (_coachData?['averageStreak'] as num?)?.toInt() ??
      _coachAverageStreak;

  int get coachTotalStudents =>
      _coachProfile?.totalStudents ??
      (_coachData?['totalStudents'] as num?)?.toInt() ??
      (_coachData?['studentsCount'] as num?)?.toInt() ??
      0;

  int get coachRetentionRate {
    final explicit = _coachProfile?.retentionRate ??
        (_coachData?['retentionRate'] as num?)?.toInt();
    if (explicit != null) return explicit;
    final total = coachTotalStudents;
    final active = coachActiveStudents;
    if (total > 0) {
      return ((active / total) * 100).round();
    }
    return 100;
  }

  int get coachSessionsPerWeek =>
      _coachProfile?.sessionsPerWeek ??
      (_coachData?['sessionsPerWeek'] as num?)?.toInt() ??
      coachTotalRoutines;

  int get coachExperienceYears =>
      _coachProfile?.yearsOfExperience ??
      (_coachData?['yearsOfExperience'] as num?)?.toInt() ??
      (_coachData?['experienceYears'] as num?)?.toInt() ??
      0;


  String? get qrBase64 => _qrBase64;
  String? get urlToShare => _urlToShare;

  String? get profilePictureKey =>
      _userData?['profilePictureKey'] ??
      _userData?['profilePicture'] ??
      _coachData?['profilePictureKey'] ??
      _coachData?['profilePicture'] ??
      _studentData?['profilePictureKey'] ??
      _studentData?['profilePicture'];

  String? get profilePictureUrl =>
      _userData?['profilePictureUrl'] ??
      (profilePictureKey != null
          ? StorageService.getServeUrl(profilePictureKey)
          : null);

  String? get bannerPictureKey {
    final key = _coachData?['bannerPictureKey'] ??
        _coachData?['bannerPicture'] ??
        _coachData?['bannerUrl'] ??
        _userData?['bannerPictureKey'] ??
        _userData?['bannerPicture'] ??
        _userData?['bannerUrl'];
    if (key != null && key.toString().trim().isNotEmpty) {
      return key.toString().trim();
    }
    return null;
  }

  String? get bannerPictureUrl {
    final direct = _coachData?['bannerPictureUrl'] ??
        _userData?['bannerPictureUrl'];
    if (direct != null && direct.toString().trim().isNotEmpty) {
      return direct.toString().trim();
    }
    final key = bannerPictureKey;
    if (key != null && key.isNotEmpty) {
      return StorageService.getServeUrl(key);
    }
    return null;
  }

  // Variables editables (Estudiante)
  double? editingWeight;
  double? editingHeight;
  double? editingBodyFatPercentage;
  String? editingActivityLevel;
  String? editingMedicalConditions;
  String? editingAllergies;
  String? editingFitnessGoal;
  String? editingFitnessExperience;
  String? editingGeneralNotes;

  // Variables editables (Entrenador)
  String? editingBio;
  String? editingCertifications;
  String? editingBannerUrl;
  int? editingYearsOfExperience;

  Future<void> fetchProfile(int userId, bool isCoach, {AuthProvider? authProvider}) async {
    _isLoading = true;
    _isCoach = isCoach;
    notifyListeners();

    try {
      final data = await UserService.getUserDetails(userId.toString());
      logger.i(data);
      if (data['data'] != null) {
        _userData = data['data'];
        _studentData = _userData?['student'];
        _coachData = _userData?['coach'];

        // Sincronizar con AuthProvider global si se proporcionó
        if (authProvider != null) {
          final pKey = profilePictureKey;
          if (pKey != null && pKey.isNotEmpty) {
            authProvider.updateProfilePicture(pKey, profilePictureUrl);
          }
          final bKey = bannerPictureKey;
          if (bKey != null && bKey.isNotEmpty) {
            authProvider.updateBannerPicture(bKey, bannerPictureUrl);
          }
        }
      }
      logger.i(_coachData);

      if (isCoach && _coachData != null) {
        final coachId = _coachData!['id'];
        if (coachId != null && coachId is int) {
          try {
            final results = await Future.wait([
              CoachService.getCoachProfile(coachId),
              StreakService.getCoachAverageStreak(coachId),
            ]);
            final profile = results[0] as CoachProfile?;
            final avgStreak = results[1] as int? ?? 0;
            _coachAverageStreak = avgStreak;

            if (profile != null) {
              final activeCount = profile.activeStudents;
              final totalCount = profile.totalStudents;
              final retention = totalCount > 0 ? ((activeCount / totalCount) * 100).round() : 100;

              _coachProfile = profile.copyWith(
                averageStreak: avgStreak,
                retentionRate: retention,
                sessionsPerWeek: profile.totalRoutinesCreated,
              );
              _coachData = {
                ..._coachData!,
                ..._coachProfile!.toJson(),
                'experienceYears': profile.yearsOfExperience,
                'yearsOfExperience': profile.yearsOfExperience,
                'averageStreak': avgStreak,
                'retentionRate': retention,
                'sessionsPerWeek': profile.totalRoutinesCreated,
                'bio': profile.bio ?? _coachData?['bio'],
                'certifications': profile.certifications ?? _coachData?['certifications'],
              };
            }
          } catch (err) {
            logger.w("Error al cargar métricas dinámicas y racha del coach: $err");
          }
        }
        _initCoachEditingValues();
        final qrData = await GeneralService.getQr(coachId);
        logger.i('qrData: $qrData');
        if (qrData != null && qrData['data'] != null) {
          _qrBase64 = qrData['data']['base64'];
          logger.i('_qrBase64: $_qrBase64');
        }
        _urlToShare = 'https://pyrosfit.com/register-info?coachId=$coachId';
      } else if (!isCoach && _studentData != null) {
        _initEditingValues();
      }
    } catch (e) {
      _showGenericErrorSnackBar();
      logger.e("Error fetching profile: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void _initEditingValues() {
    double? parseD(dynamic v) {
      if (v == null) return null;
      if (v is double) return v;
      if (v is int) return v.toDouble();
      if (v is String) return double.tryParse(v.replaceAll(',', '.'));
      return null;
    }

    editingWeight = parseD(_studentData?['weight']);
    editingHeight = parseD(_studentData?['height']);
    editingBodyFatPercentage = parseD(_studentData?['bodyFatPercentage']);
    editingActivityLevel = _studentData?['activityLevel']?.toString();
    editingMedicalConditions = _studentData?['medicalConditions']?.toString();
    editingAllergies = _studentData?['allergies']?.toString();
    editingFitnessGoal = _studentData?['fitnessGoal']?.toString();
    editingFitnessExperience = _studentData?['fitnessExperience']?.toString();
    editingGeneralNotes = _studentData?['generalNotes']?.toString();
  }

  void _initCoachEditingValues() {
    editingBio = _coachData?['bio'] ?? '';
    editingCertifications = _coachData?['certifications'] ?? '';
    editingBannerUrl = bannerPictureUrl ?? bannerPictureKey ?? _coachData?['bannerUrl'] ?? '';
    editingYearsOfExperience = coachExperienceYears;
  }

  void setEditing(bool val) {
    _isEditing = val;
    if (_isCoach) {
      _initCoachEditingValues();
    } else {
      _initEditingValues();
    }
    notifyListeners();
  }

  void setBanner(String base64Image) {
    editingBannerUrl = base64Image;
    if (_coachData != null) {
      _coachData = {
        ..._coachData!,
        'bannerUrl': base64Image,
      };
    }
    _isEditing = true;
    notifyListeners();
  }

  void updateBannerPicture(String? key, String? url) {
    editingBannerUrl = url ?? key ?? '';
    if (_coachData != null) {
      _coachData = {
        ..._coachData!,
        'bannerPictureKey': key,
        'bannerPicture': key,
        'bannerPictureUrl': url,
        'bannerUrl': url ?? key,
      };
    }
    if (_userData != null) {
      _userData = {
        ..._userData!,
        'bannerPictureKey': key,
        'bannerPicture': key,
        'bannerPictureUrl': url,
        'bannerUrl': url ?? key,
      };
    }
    notifyListeners();
  }

  void updateProfilePicture(String? key, String? url) {
    if (_userData != null) {
      _userData = {
        ..._userData!,
        'profilePictureKey': key,
        'profilePictureUrl': url,
        'profilePicture': key,
      };
    }
    if (_coachData != null) {
      _coachData = {
        ..._coachData!,
        'profilePictureKey': key,
        'profilePictureUrl': url,
        'profilePicture': key,
      };
    }
    if (_studentData != null) {
      _studentData = {
        ..._studentData!,
        'profilePictureKey': key,
        'profilePictureUrl': url,
        'profilePicture': key,
      };
    }
    notifyListeners();
  }

  void removeBanner() {
    editingBannerUrl = '';
    if (_coachData != null) {
      _coachData = {
        ..._coachData!,
        'bannerUrl': '',
        'bannerPictureKey': '',
        'bannerPicture': '',
        'bannerPictureUrl': '',
      };
    }
    if (_userData != null) {
      _userData = {
        ..._userData!,
        'bannerPictureKey': '',
        'bannerPicture': '',
        'bannerPictureUrl': '',
        'bannerUrl': '',
      };
    }
    _isEditing = true;
    notifyListeners();
  }

  void updateField(String field, dynamic value) {
    switch (field) {
      case 'weight':
        editingWeight = double.tryParse(value.toString().replaceAll(',', '.'));
        break;
      case 'height':
        editingHeight = double.tryParse(value.toString().replaceAll(',', '.'));
        break;
      case 'bodyFatPercentage':
        editingBodyFatPercentage = double.tryParse(value.toString().replaceAll(',', '.'));
        break;
      case 'activityLevel':
        editingActivityLevel = value?.toString();
        break;
      case 'medicalConditions':
        editingMedicalConditions = value?.toString();
        break;
      case 'allergies':
        editingAllergies = value?.toString();
        break;
      case 'fitnessGoal':
        editingFitnessGoal = value?.toString();
        notifyListeners();
        return;
      case 'fitnessExperience':
        editingFitnessExperience = value?.toString();
        break;
      case 'generalNotes':
        editingGeneralNotes = value?.toString();
        break;
    }
  }

  void updateCoachField(String field, dynamic value) {
    switch (field) {
      case 'bio':
        editingBio = value?.toString();
        break;
      case 'certifications':
        editingCertifications = value?.toString();
        break;
      case 'bannerUrl':
        editingBannerUrl = value?.toString();
        notifyListeners();
        return;
      case 'yearsOfExperience':
      case 'experienceYears':
        editingYearsOfExperience = int.tryParse(value?.toString() ?? '') ?? 0;
        break;
    }
  }

  Future<bool> saveProfile() async {
    if (_isCoach) {
      return await saveCoachProfile();
    } else {
      return await saveStudentProfile();
    }
  }

  Future<bool> saveStudentProfile() async {
    if (_studentData == null) return false;

    _isSaving = true;
    notifyListeners();

    try {
      final studentId = int.tryParse(_studentData!['id']?.toString() ?? '') ?? 0;
      final userId = int.tryParse((_userData?['id'] ?? _studentData!['userId'])?.toString() ?? '') ?? 0;
      final gymId = int.tryParse((_studentData!['gymId'] ?? 1)?.toString() ?? '') ?? 1;

      double? finalHeight = editingHeight;
      if (finalHeight != null && finalHeight > 0 && finalHeight < 3.0) {
        finalHeight = finalHeight * 100.0;
      }

      final studentPayload = {
        'userId': userId,
        'gymId': gymId,
        'weight': editingWeight,
        'height': finalHeight,
        'bodyFatPercentage': editingBodyFatPercentage,
        'activityLevel': editingActivityLevel,
        'medicalConditions': editingMedicalConditions,
        'allergies': editingAllergies,
        'fitnessGoal': editingFitnessGoal,
        'fitnessExperience': editingFitnessExperience,
        'generalNotes': editingGeneralNotes,
      };

      final payload = {
        'id': studentId,
        'student': studentPayload,
      };

      final response = await StudentService.updateStudent(studentId, payload);
      logger.i("Respuesta guardado estudiante: $response");

      _studentData = {
        ..._studentData!,
        ...studentPayload,
      };
      if (_userData != null) {
        _userData = {
          ..._userData!,
          'student': _studentData,
        };
      }
      _initEditingValues();
      _isEditing = false;
      return true;
    } catch (e) {
      _showSaveErrorSnackBar(e.toString().replaceAll("Exception:", "").trim());
      logger.e("Error saving student profile: $e");
      return false;
    } finally {
      _isSaving = false;
      notifyListeners();
    }
  }

  void _showGenericErrorSnackBar() {
    final ctx = scaffoldMessengerKey.currentContext;
    final msg = ctx != null
        ? AppLocalizations.of(ctx)?.commonGenericRetryError ??
            'Ocurrió un error, por favor intenta de nuevo.'
        : 'Ocurrió un error, por favor intenta de nuevo.';
    scaffoldMessengerKey.currentState?.showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _showSaveErrorSnackBar(String detail) {
    final ctx = scaffoldMessengerKey.currentContext;
    final msg = ctx != null
        ? AppLocalizations.of(ctx)?.profileSaveErrorDetail(detail) ??
            'Error al guardar datos: $detail'
        : 'Error al guardar datos: $detail';
    scaffoldMessengerKey.currentState?.showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: Colors.red,
      ),
    );
  }

  Future<bool> saveCoachProfile() async {
    if (_coachData == null) return false;

    _isSaving = true;
    notifyListeners();

    try {
      final coachId = _coachData!['id'];
      final updateData = {
        ..._coachData!,
        'bio': editingBio,
        'certifications': editingCertifications,
        'bannerUrl': editingBannerUrl,
        'yearsOfExperience': editingYearsOfExperience ?? coachExperienceYears,
        'experienceYears': editingYearsOfExperience ?? coachExperienceYears,
      };

      if (coachId != null && coachId is int) {
        await CoachService.updateCoach(coachId, updateData);
      }

      _coachData = updateData;
      if (_coachProfile != null) {
        _coachProfile = _coachProfile!.copyWith(
          bio: editingBio,
          certifications: editingCertifications,
          bannerPicture: editingBannerUrl,
          yearsOfExperience: editingYearsOfExperience ?? coachExperienceYears,
        );
      }
      _isEditing = false;
      return true;
    } catch (e) {
      logger.e("Error saving coach profile: $e");
      // En caso de que el endpoint específico de coach aún no persista en backend,
      // actualizamos el estado local como en la web
      _coachData = {
        ..._coachData!,
        'bio': editingBio,
        'certifications': editingCertifications,
        'bannerUrl': editingBannerUrl,
      };
      _isEditing = false;
      return true;
    } finally {
      _isSaving = false;
      notifyListeners();
    }
  }
}

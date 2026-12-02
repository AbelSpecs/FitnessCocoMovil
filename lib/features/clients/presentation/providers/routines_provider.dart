import 'package:pyrosfitmovil/core/utils/exercise_filter.dart';
import 'package:flutter/material.dart';
import 'package:pyrosfitmovil/core/utils/globals.dart';
import 'package:pyrosfitmovil/core/models/daily_student_exercise_model.dart';
import 'package:pyrosfitmovil/core/models/exercise_model.dart';
import 'package:pyrosfitmovil/core/models/muscle_group_model.dart';
import 'package:pyrosfitmovil/core/services/routine_service.dart';
import 'package:pyrosfitmovil/core/utils/logger.dart';
import 'package:pyrosfitmovil/features/auth/presentation/controllers/auth_provider.dart';
import 'package:pyrosfitmovil/l10n/generated/app_localizations.dart';

class RoutinesProvider extends ChangeNotifier {
  final AuthProvider authProvider;

  List<DailyStudentExercise> _routines = [];
  List<MuscleGroup> _muscleGroups = [];
  List<ExerciseModel> _exercises = [];

  bool _isLoading = false;
  DateTime _selectedDate = DateTime.now();
  int? _currentStudentId;

  RoutinesProvider(this.authProvider) {
    _loadMuscleGroups();
  }

  List<DailyStudentExercise> get routines => _routines;
  List<MuscleGroup> get muscleGroups => _muscleGroups;
  List<ExerciseModel> get exercises => _exercises;
  bool get isLoading => _isLoading;
  DateTime get selectedDate => _selectedDate;

  void _showErrorSnackBar({bool isCreateExercise = false}) {
    final ctx = scaffoldMessengerKey.currentContext;
    final l10n = ctx != null ? AppLocalizations.of(ctx) : null;
    final msg = isCreateExercise
        ? (l10n?.clientsCreateExerciseError ?? 'Ocurrió un error al crear el ejercicio.')
        : (l10n?.commonGenericRetryError ?? 'Ocurrió un error, por favor intenta de nuevo.');
    scaffoldMessengerKey.currentState?.showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: Colors.red,
      ),
    );
  }

  Future<void> loadRoutinesForStudent(int studentId, DateTime date) async {
    _currentStudentId = studentId;
    _selectedDate = date;
    _isLoading = true;
    notifyListeners();

    try {
      final dateStr = date.toIso8601String();
      final rawData =
          await RoutineService.getDailyStudentExercisesByStudentIdAndDate(
              studentId, dateStr);
      logDebug('Loaded routines for student $studentId on $dateStr: $rawData');
      if (rawData != null) {
        logDebug('Raw data for routines: $rawData');
        final parsed =
            rawData.map((e) => DailyStudentExercise.fromJson(e)).toList();
        // Enriquecer con información de video si no vino en el DTO
        final enriched = await Future.wait(parsed.map((e) async {
          if (!e.hasVideo && e.exerciseId > 0) {
            try {
              final exData = await RoutineService.getExercise(e.exerciseId);
              if (exData != null) {
                final vKey = exData['videoKey']?.toString();
                final vUrl = exData['videoUrl']?.toString();
                if ((vKey != null && vKey.isNotEmpty) || (vUrl != null && vUrl.isNotEmpty)) {
                  return e.copyWith(videoKey: vKey, videoUrl: vUrl);
                }
              }
            } catch (_) {}
          }
          return e;
        }));
        _routines = enriched;
        logDebug('Parsed routines: $_routines');
      } else {
        _routines = [];
        logDebug('Parsed empty routines: $_routines');
      }
    } catch (e) {
      _showErrorSnackBar();
      debugPrint("Error loading routines: $e");
      _routines = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _loadMuscleGroups() async {
    try {
      final rawData = await RoutineService.getMuscleGroups();
      if (rawData != null) {
        _muscleGroups = rawData.map((e) => MuscleGroup.fromJson(e)).toList();
        notifyListeners();
      }
    } catch (e) {
      _showErrorSnackBar();
      debugPrint("Error loading muscle groups: $e");
    }
  }

  Future<void> loadExercisesForMuscleGroup(int muscleGroupId) async {
    try {
      final coachId = resolveCoachIdForExerciseQuery(authProvider.user);
      final rawData = await RoutineService.getExerciseByMuscleGroupId(
        muscleGroupId,
        coachId: coachId,
      );
      if (rawData != null) {
        final list = rawData.map((e) => ExerciseModel.fromJson(e)).toList();
        _exercises = filterExercisesForUser(list, authProvider.user, _currentStudentId);
        notifyListeners();
      }
    } catch (e) {
      _showErrorSnackBar();
      debugPrint("Error loading exercises: $e");
    }
  }

  void clearExercises() {
    _exercises = [];
    notifyListeners();
  }

  Future<bool> deleteRoutine(int dailyExerciseId) async {
    bool success =
        await RoutineService.deleteDailyStudentExercises(dailyExerciseId);
    if (success && _currentStudentId != null) {
      _routines.removeWhere((r) => r.dailyExerciseId == dailyExerciseId);
      notifyListeners();
    }
    return success;
  }

  Future<bool> saveNewRoutine(Map<String, dynamic> data) async {
    try {
      final response = await RoutineService.postDailyStudentExercises(data);
      if (response != null && _currentStudentId != null) {
        await loadRoutinesForStudent(_currentStudentId!, _selectedDate);
        return true;
      }
    } catch (e) {
      _showErrorSnackBar();
      debugPrint("Error saving new routine: $e");
    }
    return false;
  }

  Future<bool> updateRoutine(int dailyExerciseId, Map<String, dynamic> data,
      List<Map<String, dynamic>> newSets) async {
    logDebug(dailyExerciseId);
    logDebug(data);
    logDebug(newSets);
    try {
      final response = await RoutineService.updateDailyStudentsExercises(
          dailyExerciseId, data);

      logDebug(response);

      for (var set in newSets) {
        await RoutineService.postDailyExercisesSets(set);
      }

      if (response != null && _currentStudentId != null) {
        await loadRoutinesForStudent(_currentStudentId!, _selectedDate);
        return true;
      }
    } catch (e) {
      _showErrorSnackBar();
      debugPrint("Error updating routine: $e");
    }
    return false;
  }

  Future<ExerciseModel?> createCustomExercise(
    String name,
    int muscleGroupId, {
    String? videoKey,
    String? videoUrl,
    String? description,
  }) async {
    try {
      final user = authProvider.user;
      final isIndependent = isUserIndependent(user);
      final coachId = isIndependent
          ? ((user?.coachId != null && user!.coachId! > 0)
              ? user.coachId
              : (user?.myCoachId != null && user!.myCoachId! > 0 ? user.myCoachId : null))
          : user?.coachId;
      if (!isIndependent && coachId == null) return null;

      final data = {
        "exercise": {
          "coachId": coachId,
          "name": name.trim(),
          "description": description?.trim() ?? "",
          "muscleGroupId": muscleGroupId,
          "videoKey": videoKey?.trim().isNotEmpty == true ? videoKey!.trim() : null,
          "videoUrl": videoUrl?.trim().isNotEmpty == true ? videoUrl!.trim() : null,
          "isCustom": true
        }
      };

      final response = await RoutineService.postExercise(
        data,
        userId: user?.id,
      );
      if (response != null) {
        await loadExercisesForMuscleGroup(muscleGroupId);
        final created = _exercises.firstWhere(
          (e) => e.name.toLowerCase() == name.trim().toLowerCase(),
          orElse: () => ExerciseModel(
            id: response['id'] ?? response['exercise']?['id'] ?? 0,
            coachId: coachId,
            name: name.trim(),
            description: description?.trim(),
            muscleGroupId: muscleGroupId,
            videoKey: videoKey,
            videoUrl: videoUrl,
            isCustom: true,
          ),
        );
        return created;
      }
    } catch (e) {
      _showErrorSnackBar(isCreateExercise: true);
      debugPrint("Error creating custom exercise: $e");
    }
    return null;
  }
}

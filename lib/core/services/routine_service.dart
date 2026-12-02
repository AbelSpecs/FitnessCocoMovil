import 'package:pyrosfitmovil/core/network/api_client.dart';
import 'package:pyrosfitmovil/core/utils/logger.dart';

class RoutineService {
  static final _api = ApiClient.instance;

  // Muscle Groups
  static Future<List<dynamic>?> getMuscleGroups() async {
    try {
      final response = await _api.get('/MuscleGroups');
      if (response.data != null && response.data['data'] != null) {
        return response.data['data'] as List<dynamic>;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  // Exercises
  static Future<List<dynamic>?> getExerciseByMuscleGroupId(
    int id, {
    int? coachId,
  }) async {
    try {
      final response = await _api.get(
        '/Exercises/muscle-group/$id',
        queryParameters:
            coachId != null && coachId > 0 ? {'coachId': coachId} : null,
      );
      if (response.data != null && response.data['data'] != null) {
        return response.data['data'] as List<dynamic>;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  static Future<Map<String, dynamic>?> postExercise(
    Map<String, dynamic> data, {
    int? userId,
  }) async {
    try {
      final response = await _api.post(
        '/Exercises',
        data: data,
        queryParameters: userId != null && userId > 0 ? {'userId': userId} : null,
      );
      if (response.data != null && response.data['data'] != null) {
        return response.data['data'] as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  static Future<Map<String, dynamic>?> getExercise(int id) async {
    try {
      final response = await _api.get('/Exercises/$id');
      if (response.data != null && response.data['data'] != null) {
        return response.data['data'] as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      return null;
    }
  }


  static Future<List<dynamic>?> getExerciseByCoachId(int id) async {
    try {
      final response = await _api.get('/Exercises/coach/$id');
      if (response.data != null && response.data['data'] != null) {
        return response.data['data'] as List<dynamic>;
      }
      return null;
    } catch (e) {
      logError('Error fetching exercises by coach id: $e');
      return null;
    }
  }

  static Future<Map<String, dynamic>?> updateExercise(
    int id,
    Map<String, dynamic> data, {
    int? userId,
  }) async {
    try {
      // El endpoint PUT /Exercises/{id} recibe ExerciseUpdateDto plano (sin wrapper 'exercise')
      final payload = data.containsKey('exercise') && data['exercise'] is Map<String, dynamic>
          ? data['exercise'] as Map<String, dynamic>
          : data;
      final response = await _api.put(
        '/Exercises/$id',
        data: payload,
        queryParameters: userId != null && userId > 0 ? {'userId': userId} : null,
      );
      if (response.data != null && response.data['data'] != null) {
        return response.data['data'] as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      logError('Error updating exercise: $e');
      return null;
    }
  }

  static Future<bool> deleteExercise(int id, {int? userId}) async {
    try {
      final response = await _api.delete(
        '/Exercises/$id',
        queryParameters: userId != null && userId > 0 ? {'userId': userId} : null,
      );
      return response.statusCode == 200 || response.statusCode == 204;
    } catch (e) {
      logError('Error deleting exercise: $e');
      return false;
    }
  }

  // DailyStudentExercises
  static Future<List<dynamic>?> getDailyStudentExercisesByStudentIdAndDate(
      int studentId, String date) async {
    try {
      final response = await _api
          .get('/DailyStudentExercises/student/$studentId/date/$date');
      logDebug(
          'Fetching daily student exercises for student $studentId on $date - Response: ${response.data['data']}');
      if (response.data != null && response.data['data'] != null) {
        return response.data['data'] as List<dynamic>;
      }
      return null;
    } catch (e) {
      logError('Error fetching daily student exercises: $e');
      return null;
    }
  }

  static Future<Map<String, dynamic>?> postDailyStudentExercises(
      Map<String, dynamic> data) async {
    try {
      final response = await _api.post('/DailyStudentExercises', data: data);
      if (response.data != null && response.data['data'] != null) {
        return response.data['data'] as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  static Future<Map<String, dynamic>?> updateDailyStudentsExercises(
      int id, Map<String, dynamic> data) async {
    try {
      final payload = Map<String, dynamic>.from(data);
      payload['id'] = id;
      final response = await _api.put('/DailyStudentExercises/$id', data: payload);
      if (response.data != null && response.data['data'] != null) {
        return response.data['data'] as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  static Future<bool> deleteDailyStudentExercises(int id) async {
    try {
      final response = await _api.delete('/DailyStudentExercises/$id');
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  // DailyExerciseSets
  static Future<Map<String, dynamic>?> postDailyExercisesSets(
      Map<String, dynamic> data) async {
    try {
      final response =
          await _api.post('/DailyExerciseSets', data: {'set': data});
      if (response.data != null && response.data['data'] != null) {
        return response.data['data'] as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  static Future<bool> updateCompleteDailyStudentExercises(
      int id, Map<String, dynamic> data) async {
    logDebug(data);
    try {
      final response =
          await _api.put('/DailyStudentExercises/complete/$id', data: data);
      if (response.data != null) {
        // En backend C# retorna Response<bool> donde data es bool (true/false) e isSuccess es bool
        if (response.data['data'] == true || response.data['isSuccess'] == true) {
          return true;
        }
        if (response.data['data'] is Map) {
          return true;
        }
      }
      return response.statusCode == 200 || response.statusCode == 204;
    } catch (e) {
      logError('Error updating complete daily student exercise: $e');
      return false;
    }
  }

  static Future<bool> deleteDailyExercisesSets(int id) async {
    try {
      final response = await _api.delete('/DailyExerciseSets/$id');
      return response.statusCode == 200 || response.statusCode == 204;
    } catch (e) {
      logError('Error deleting daily exercise set: $e');
      return false;
    }
  }

  static Future<Map<String, dynamic>?> updateDailyExercisesSets(
      int id, Map<String, dynamic> data) async {
    logDebug(id);
    logDebug(data);

    try {
      final response = await _api.put('/DailyExerciseSets/$id', data: data);
      if (response.data != null && response.data['data'] != null) {
        return response.data['data'] as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}

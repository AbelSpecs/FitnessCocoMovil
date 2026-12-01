import 'package:pyrosfitmovil/core/network/api_client.dart';
import 'package:pyrosfitmovil/features/auth/data/models/user_auth_model.dart';
import 'package:dio/dio.dart';

import 'package:logger/logger.dart';

final logger = Logger();

class AuthService {
  static final Dio _api = ApiClient.instance;

  static Future<Map<String, dynamic>> login(
      LoginCredentials credentials) async {
    logger.i('Api: ${_api.options.baseUrl}');
    logger.i('Intentando iniciar sesión con: ${credentials.toJson()}');
    try {
      final response =
          await _api.post('/Users/Login', data: credentials.toJson());

      if (response.data != null) {
        if (response.data['success'] == false) {
           throw Exception(response.data['message'] ?? 'Credenciales incorrectas');
        }
        logger.i('Sesión iniciada con: ${response.data['data']}');
        return response.data['data'] as Map<String, dynamic>;
      }
      throw Exception('Ha ocurrido un error intenta nuevamente');
    } on DioException catch (e) {
      if (e.response != null && e.response?.data != null) {
         final data = e.response!.data;
         if (data is Map && data['success'] == false) {
            throw Exception(data['message'] ?? 'Error de servidor');
         }
      }
      throw Exception('Ha ocurrido un error intenta nuevamente');
    } catch (e) {
      logger.e('Error en login: $e');
      if (e.toString().contains('Exception:')) {
        rethrow;
      }
      throw Exception('Ha ocurrido un error intenta nuevamente');
    }
  }

  static Future<Map<String, dynamic>?> register(RegisterCredentials data) async {
    try {
      final payload = {
        ...data.toJson(),
        'preferredLanguage': ApiClient.currentLanguage,
      };
      final response = await _api.post('/Users/RegisterUser', data: payload);
      if (response.data != null && response.data['success'] == false) {
         throw Exception(response.data['message'] ?? 'Error de servidor');
      }
      if (response.data != null) {
        final resData = response.data['data'] ?? response.data;
        if (resData is Map<String, dynamic>) {
          return resData;
        }
        if (response.data is Map<String, dynamic>) {
          return response.data as Map<String, dynamic>;
        }
      }
      return null;
    } on DioException catch (e) {
      String? errorMsg;
      if (e.response != null && e.response?.data != null) {
        final respData = e.response!.data;
        if (respData is Map) {
          errorMsg = respData['message'] ?? respData['title'] ?? respData['error'];
          if (errorMsg == null && respData['errors'] != null && respData['errors'] is Map) {
            final errMap = respData['errors'] as Map;
            final firstList = errMap.values.firstOrNull;
            if (firstList is List && firstList.isNotEmpty) {
              errorMsg = firstList.first.toString();
            } else {
              errorMsg = firstList?.toString();
            }
          }
        } else if (respData is String && respData.isNotEmpty) {
          errorMsg = respData;
        }
      }
      throw Exception(errorMsg ?? 'Ha ocurrido un error al registrar. Intenta nuevamente');
    } catch (e) {
      if (e.toString().contains('Exception:')) {
        rethrow;
      }
      throw Exception('Ha ocurrido un error intenta nuevamente');
    }
  }

  static Future<void> associateCoach(CoachStudent data) async {
    if (data.coachId <= 0) return;
    try {
      await _api.post('/CoachStudents', data: data.toJson());
    } on DioException catch (e) {
      if (e.response != null && e.response?.data != null) {
        final respData = e.response!.data;
        if (respData is Map) {
          final msg = respData['message'] ?? respData['title'] ?? respData['error'];
          if (msg != null) {
            logger.w("Aviso al asociar coach: $msg");
            return;
          }
        }
      }
      logger.w("Aviso al asociar coach: $e");
    } catch (e) {
      logger.w("Error general al asociar coach: $e");
    }
  }

  static Future<Map<String, dynamic>> confirmEmail({
    int? userId,
    required String code,
  }) async {
    try {
      final response = await _api.post('/Users/ConfirmEmail', data: {
        'code': code,
        'token': code,
        if (userId != null) 'userId': userId,
      });

      if (response.data != null) {
        if (response.data['isSuccess'] == false || response.data['success'] == false) {
          throw Exception(
              response.data['message'] ?? 'El código de activación es inválido o ha expirado.');
        }
        return response.data is Map<String, dynamic>
            ? response.data as Map<String, dynamic>
            : <String, dynamic>{};
      }
      throw Exception('Ha ocurrido un error al confirmar tu cuenta.');
    } on DioException catch (e) {
      if (e.response != null && e.response?.data != null) {
        final data = e.response!.data;
        if (data is Map) {
          final msg = data['message'] ?? data['title'];
          if (msg != null) throw Exception(msg.toString());
        }
      }
      throw Exception('El enlace de activación ha expirado o ya ha sido utilizado.');
    } catch (e) {
      logger.e('Error en confirmEmail: ');
      if (e.toString().contains('Exception:')) {
        rethrow;
      }
      throw Exception('Ha ocurrido un error al confirmar tu cuenta.');
    }
  }

  static Future<Map<String, dynamic>> forgotPassword(String email) async {
    try {
      final response = await _api.post('/Users/ForgotPassword', data: {
        'email': email.trim(),
      });

      if (response.data != null) {
        if (response.data['isSuccess'] == false || response.data['success'] == false) {
          throw Exception(
              response.data['message'] ?? 'No se pudo enviar el correo de recuperación.');
        }
        return response.data is Map<String, dynamic>
            ? response.data as Map<String, dynamic>
            : <String, dynamic>{};
      }
      return <String, dynamic>{};
    } on DioException catch (e) {
      if (e.response != null && e.response?.data != null) {
        final data = e.response!.data;
        if (data is Map) {
          final msg = data['message'] ?? data['title'];
          if (msg != null) throw Exception(msg.toString());
        }
      }
      throw Exception('Ha ocurrido un error al solicitar la recuperación de contraseña.');
    } catch (e) {
      logger.e('Error en forgotPassword: ');
      if (e.toString().contains('Exception:')) {
        rethrow;
      }
      throw Exception('Ha ocurrido un error al solicitar la recuperación de contraseña.');
    }
  }

  static Future<Map<String, dynamic>> resetPassword({
    int? userId,
    required String code,
    required String newPassword,
    String? confirmPassword,
  }) async {
    try {
      final response = await _api.post('/Users/ResetPassword', data: {
        'code': code,
        'token': code,
        'newPassword': newPassword,
        'confirmPassword': confirmPassword ?? newPassword,
        if (userId != null) 'userId': userId,
      });

      if (response.data != null) {
        if (response.data['isSuccess'] == false || response.data['success'] == false) {
          throw Exception(
              response.data['message'] ?? 'No se pudo restablecer la contraseña.');
        }
        return response.data is Map<String, dynamic>
            ? response.data as Map<String, dynamic>
            : <String, dynamic>{};
      }
      return <String, dynamic>{};
    } on DioException catch (e) {
      if (e.response != null && e.response?.data != null) {
        final data = e.response!.data;
        if (data is Map) {
          final msg = data['message'] ?? data['title'];
          if (msg != null) throw Exception(msg.toString());
        }
      }
      throw Exception('El enlace de restablecimiento ha expirado o ya ha sido utilizado.');
    } catch (e) {
      logger.e('Error en resetPassword: $e');
      if (e.toString().contains('Exception:')) {
        rethrow;
      }
      throw Exception('Ha ocurrido un error al restablecer la contraseña.');
    }
  }
}
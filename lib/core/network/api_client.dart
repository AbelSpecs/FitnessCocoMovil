import 'dart:ui';

import 'package:dio/dio.dart';

class ApiClient {
  static String _currentLanguage = _resolveInitialLanguage();

  static String _resolveInitialLanguage() {
    final code = PlatformDispatcher.instance.locale.languageCode.toLowerCase();
    return code == 'es' ? 'es' : 'en';
  }

  static final Dio _dio = Dio(BaseOptions(
    // baseUrl: dotenv.env['API_BASE_URL'] ?? 'https://api.pyrosfit.com/api/v1',//'http://10.0.2.2:5242/api',
    baseUrl: 'https://api.pyrosfit.com/api/v1',
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
    headers: {
      'Content-Type': 'application/json',
      'Accept-Language': _currentLanguage,
    },
  ));

  /// Idioma activo sincronizado con las peticiones al backend ('es' o 'en').
  static String get currentLanguage => _currentLanguage;

  /// Actualiza el header Accept-Language que se enviará en todas las peticiones HTTP.
  static void setLanguage(String languageCode) {
    final normalized = languageCode.toLowerCase().startsWith('es') ? 'es' : 'en';
    _currentLanguage = normalized;
    _dio.options.headers['Accept-Language'] = normalized;
  }

  static Dio get instance => _dio;
}

import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:pyrosfitmovil/core/network/api_client.dart';
import 'package:pyrosfitmovil/core/services/notification_service.dart';
import 'package:pyrosfitmovil/core/services/user_service.dart';

/// Administra el idioma activo de la aplicación (ES / EN).
/// - `_locale == null`: modo automático según la región/idioma del dispositivo.
/// - `_locale != null`: preferencia manual elegida por el usuario.
class LocaleProvider extends ChangeNotifier {
  static const String _storageKey = 'pyrosfit_locale';

  static const IOSOptions _iosOptions = IOSOptions(
    accessibility: KeychainAccessibility.first_unlock,
    synchronizable: false,
  );

  static const AndroidOptions _androidOptions = AndroidOptions(
    resetOnError: true,
  );

  static const FlutterSecureStorage _storage = FlutterSecureStorage(
    aOptions: _androidOptions,
    iOptions: _iosOptions,
  );

  Locale? _locale;

  /// Locale explícito (`null` = automático según el dispositivo).
  Locale? get locale => _locale;

  /// Código de idioma efectivo ('es' o 'en'), incluso cuando está en modo automático.
  String get effectiveLanguageCode {
    if (_locale != null) {
      return _locale!.languageCode.toLowerCase() == 'es' ? 'es' : 'en';
    }
    return resolveLocale(PlatformDispatcher.instance.locale).languageCode;
  }

  /// Regla de resolución regional:
  /// Cualquier variante de español (es_VE, es_CO, es_MX, es_ES, es_US...) -> 'es'.
  /// Cualquier otro idioma/región -> 'en'.
  static Locale resolveLocale(Locale? deviceLocale) {
    if (deviceLocale != null && deviceLocale.languageCode.toLowerCase() == 'es') {
      return const Locale('es');
    }
    return const Locale('en');
  }

  /// Carga la preferencia guardada y sincroniza el header Accept-Language en ApiClient.
  Future<void> init() async {
    try {
      final saved = await _storage.read(
        key: _storageKey,
        iOptions: _iosOptions,
        aOptions: _androidOptions,
      );
      if (saved == 'es' || saved == 'en') {
        _locale = Locale(saved!);
      } else {
        _locale = null;
      }
    } catch (e) {
      debugPrint('Error leyendo preferencia de idioma: $e');
      _locale = null;
    }
    _syncApiHeader();
    notifyListeners();
  }

  /// Actualiza el idioma (`null` vuelve al modo automático por región).
  /// Si [userId] está presente, sincroniza también la preferencia en backend
  /// (`PUT /Users/{userId}/language` y token FCM) en segundo plano.
  Future<void> setLocale(Locale? newLocale, {int? userId}) async {
    _locale = newLocale;
    try {
      await _storage.delete(
        key: _storageKey,
        iOptions: _iosOptions,
        aOptions: _androidOptions,
      );
      if (newLocale != null) {
        await _storage.write(
          key: _storageKey,
          value: newLocale.languageCode,
          iOptions: _iosOptions,
          aOptions: _androidOptions,
        );
      }
    } catch (e) {
      debugPrint('Error guardando preferencia de idioma: $e');
    }
    _syncApiHeader();
    notifyListeners();

    if (userId != null && userId > 0) {
      unawaited(syncLanguageWithBackend(userId));
    }
  }

  /// Persiste el idioma efectivo del usuario en el backend y actualiza el idioma del token FCM.
  Future<void> syncLanguageWithBackend(int userId) async {
    final lang = effectiveLanguageCode;
    try {
      await UserService.updatePreferredLanguage(userId, lang);
    } catch (e) {
      debugPrint('Aviso sincronizando idioma en /Users/$userId/language: $e');
    }
    try {
      await NotificationService.syncTokenWithBackend(
        userId: userId,
        languageOverride: lang,
      );
    } catch (e) {
      debugPrint('Aviso sincronizando idioma en token FCM: $e');
    }
  }

  void _syncApiHeader() {
    ApiClient.setLanguage(effectiveLanguageCode);
  }
}

import 'dart:async';
import 'package:pyrosfitmovil/features/exercises/presentation/controllers/exercises_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:pyrosfitmovil/core/network/api_client.dart';
import 'package:pyrosfitmovil/core/providers/locale_provider.dart';
import 'package:pyrosfitmovil/core/utils/globals.dart';
import 'package:pyrosfitmovil/l10n/generated/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:pyrosfitmovil/features/auth/presentation/controllers/auth_provider.dart';
import 'package:pyrosfitmovil/core/router/route_tree.dart';
import 'package:pyrosfitmovil/theme/app_theme.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'package:pyrosfitmovil/features/student_routines/presentation/providers/student_routines_provider.dart';

import 'package:intl/date_symbol_data_local.dart';
import 'package:flutter/foundation.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:pyrosfitmovil/core/services/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  const envFile = kReleaseMode ? '.env.production' : '.env.development';
  try {
    await dotenv.load(fileName: envFile);
  } catch (e) {
    debugPrint('Aviso al cargar $envFile: $e');
  }

  try {
    await initializeDateFormatting('es', null);
    await initializeDateFormatting('en', null);
  } catch (e) {
    debugPrint('Aviso al inicializar formato de fechas: $e');
  }

  final localeProvider = LocaleProvider();
  try {
    await localeProvider.init().timeout(const Duration(seconds: 3));
  } catch (e) {
    debugPrint('Aviso al inicializar idioma: $e');
  }

  // Inicializar y esperar la sesión guardada ANTES de inicializar el router y los widgets
  final authProvider = AuthProvider();
  try {
    await authProvider.initAuth().timeout(const Duration(seconds: 3));
  } catch (e) {
    debugPrint('Aviso al inicializar sesión: $e');
  }

  final router = AppRouter.createRouter(authProvider);

  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider.value(value: localeProvider),
      ChangeNotifierProvider.value(value: authProvider),
      ChangeNotifierProvider(create: (_) => StudentRoutinesProvider()),
      ChangeNotifierProvider(create: (_) => ExercisesProvider()),
    ],
    child: MyApp(router: router),
  ));

  // Inicializar Firebase y notificaciones DESPUÉS de montar la UI para nunca bloquear el primer frame en iOS
  unawaited(_initFirebaseAndNotifications(initialUserId: authProvider.user?.id));
}

Future<void> _initFirebaseAndNotifications({int? initialUserId}) async {
  try {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp();
    }
    await NotificationService.initialize();
    if (initialUserId != null && initialUserId > 0) {
      await NotificationService.syncTokenWithBackend(userId: initialUserId);
    }
  } catch (e) {
    debugPrint('Aviso al inicializar Firebase/Notificaciones: $e');
  }
}

class MyApp extends StatelessWidget {
  final GoRouter router;
  const MyApp({super.key, required this.router});

  @override
  Widget build(BuildContext context) {
    final locale = context.watch<LocaleProvider>().locale;

    return MaterialApp.router(
      scaffoldMessengerKey: scaffoldMessengerKey,
      routerConfig: router,
      title: 'PyrosFit',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      locale: locale,
      supportedLocales: const [
        Locale('es'),
        Locale('en'),
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      localeResolutionCallback: (deviceLocale, supportedLocales) {
        final resolved = LocaleProvider.resolveLocale(deviceLocale);
        if (locale == null) {
          ApiClient.setLanguage(resolved.languageCode);
        }
        return resolved;
      },
    );
  }
}

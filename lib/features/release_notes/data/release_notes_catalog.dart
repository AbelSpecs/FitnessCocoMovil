import 'package:flutter/material.dart';
import 'package:pyrosfitmovil/features/release_notes/data/models/release_note_model.dart';

/// Catálogo centralizado de versiones y notas de lanzamiento de PyrosFit.
/// 
/// Este catálogo es la única fuente de la verdad para:
/// 1. Mostrar el modal automático cuando el usuario actualiza la app.
/// 2. Alimentar el feed / pantalla de historial de versiones.
/// 3. Servir de base o fallback si en el futuro se consulta una API remota.
class ReleaseNotesCatalog {
  ReleaseNotesCatalog._();

  /// Listado histórico de todas las versiones ordenadas de la más reciente a la más antigua.
  static final List<ReleaseNote> _releases = [
    ReleaseNote(
      version: '1.0.0',
      buildNumber: 21,
      releaseDate: DateTime(2026, 12, 7),
      title: 'Notificaciones corregidas en iPhone',
      subtitle:
          'Mejoramos el registro y la recepción de notificaciones push en dispositivos iOS.',
      isMajor: false,
      items: [
        const ReleaseItem(
          title: 'Notificaciones push corregidas en iPhone',
          description:
              'Solucionamos el problema que impedía registrar y recibir notificaciones push en iPhone (iOS), mejorando además su visualización cuando la app está abierta.',
          type: ReleaseItemType.fix,
          audience: TargetAudience.all,
          icon: Icons.notifications_active_outlined,
        ),
      ],
    ),
    ReleaseNote(
      version: '1.0.0',
      buildNumber: 18,
      releaseDate: DateTime(2026, 12, 2),
      title: 'Nuevo soporte de idiomas y mejoras en ejercicios',
      subtitle:
          'Ahora puedes usar PyrosFit en español o inglés y disfrutar de un catálogo de ejercicios más claro y ordenado.',
      isMajor: false,
      items: [
        const ReleaseItem(
          title: 'PyrosFit ahora en Español e Inglés',
          description:
              'Puedes elegir tu idioma preferido desde tu perfil para navegar por toda la app como prefieras.',
          type: ReleaseItemType.feature,
          audience: TargetAudience.all,
          icon: Icons.language,
        ),
        const ReleaseItem(
          title: 'Ejercicios mejor identificados',
          description:
              'Ahora es más fácil distinguir entre los ejercicios de la biblioteca base y los personalizados al armar rutinas.',
          type: ReleaseItemType.improvement,
          audience: TargetAudience.all,
          icon: Icons.label_outline,
        ),
        const ReleaseItem(
          title: 'Mejoras en la lista de ejercicios y estabilidad',
          description:
              'Ajustamos la organización de ejercicios para que veas siempre tu catálogo y la biblioteca base, junto con mejoras generales.',
          type: ReleaseItemType.fix,
          audience: TargetAudience.all,
          icon: Icons.build_circle_outlined,
        ),
      ],
    ),
    ReleaseNote(
      version: '1.0.0',
      buildNumber: 17,
      releaseDate: DateTime(2026, 11, 25),
      title: 'Modificación de campos en la edición de perfil',
      subtitle: '',
      isMajor: false,
      items: [
        const ReleaseItem(
          title: 'Arreglado bug de campos en el perfil',
          description:
              'Arreglado bug que no permitía editar algunos campos en el perfil',
          type: ReleaseItemType.fix,
          audience: TargetAudience.all,
          icon: Icons.build_circle_outlined,
        ),
      ],
    ),
    ReleaseNote(
      version: '1.0.0',
      buildNumber: 16,
      releaseDate: DateTime(2026, 11, 16),
      title: 'Arreglado bug que no permitia subir videos de youtube',
      subtitle: '',
      isMajor: false,
      items: [
        const ReleaseItem(
          title: 'Arreglado bug de videos',
          description:
              'Arreglado bug que no permitia al momento de crear un ejercicio, agregar un video o enlace a youtube',
          type: ReleaseItemType.fix,
          audience: TargetAudience.all,
          icon: Icons.build_circle_outlined,
        ),
      ],
    ),
    ReleaseNote(
      version: '1.0.0',
      buildNumber: 15,
      releaseDate: DateTime(2026, 11, 15),
      title: 'Baja de Datos, Tickets y Sugerencias, Pagos',
      subtitle: '',
      isMajor: false,
      items: [
        const ReleaseItem(
          title: 'Agregado opción de baja de datos en el sistema',
          description:
              'Botón de baja en perfil',
          type: ReleaseItemType.improvement,
          audience: TargetAudience.all,
          icon: Icons.trending_up,
        ),
        const ReleaseItem(
          title: 'Agregado sección para reportar bugs o sugerencias',
          description:
              'Botón de sugerencias en perfil',
          type: ReleaseItemType.feature,
          audience: TargetAudience.all,
          icon: Icons.auto_awesome,
        ),
        const ReleaseItem(
          title: 'Consultas o historial de pagos',
          description:
              '',
          type: ReleaseItemType.feature,
          audience: TargetAudience.all,
          icon: Icons.auto_awesome,
        ),
      ],
    ),
    ReleaseNote(
      version: '1.0.0',
      buildNumber: 13,
      releaseDate: DateTime(2026, 11, 10),
      title: 'Datos Antropomórficos y Onboarding',
      subtitle: '',
      isMajor: false,
      items: [
        const ReleaseItem(
          title: 'Agregados datos Antropomórficos extras en el perfil de usuario',
          description:
              'Agregados datos extras en el perfil',
          type: ReleaseItemType.improvement,
          audience: TargetAudience.all,
          icon: Icons.trending_up,
        ),
        const ReleaseItem(
          title: 'Agregado Tutorial u onboarding al sistema',
          description:
              '',
          type: ReleaseItemType.feature,
          audience: TargetAudience.all,
          icon: Icons.auto_awesome,
        ),
      ],
    ),
    ReleaseNote(
      version: '1.0.0',
      buildNumber: 12,
      releaseDate: DateTime(2026, 10, 30),
      title: 'Solventado bug en dispositivos iOS',
      subtitle: 'Solventado bug que no permitia las notificaciones en dispositivos iOS',
      isMajor: false,
      items: [
        const ReleaseItem(
          title: 'Disponible notificaciones en dispositivos iOS',
          description:
              'Las notificaciones en iphone se encuentran funcionales.',
          type: ReleaseItemType.fix,
          audience: TargetAudience.all,
          icon: Icons.build_circle_outlined,
        ),
      ],
    ),
    ReleaseNote(
      version: '1.0.0',
      buildNumber: 8,
      releaseDate: DateTime(2026, 10, 21),
      title: '¡Novedades y Notificaciones!',
      subtitle: 'Mejoras en la experiencia de usuario y herramientas para entrenadores.',
      isMajor: false,
      items: [
        const ReleaseItem(
          title: 'Feed para novedades',
          description:
              'Visualiza las novedades y mejoras que se han realizado en la aplicación.',
          type: ReleaseItemType.feature,
          audience: TargetAudience.all,
          icon: Icons.auto_awesome,
        ),
        const ReleaseItem(
          title: 'Alarma de creación de rutina para entrenadores',
          description:
              'Los entrenadores ahora reciben recordatorios automáticos para preparar las rutinas de sus clientes a tiempo.',
          type: ReleaseItemType.feature,
          audience: TargetAudience.coach,
          icon: Icons.notifications_active_outlined,
        ),
      ],
    ),
    ReleaseNote(
      version: '1.0.0',
      buildNumber: 7,
      releaseDate: DateTime(2026, 2, 20),
      title: '¡Bienvenido al nuevo PyrosFit!',
      subtitle: 'La plataforma definitiva para llevar tu entrenamiento al siguiente nivel.',
      isMajor: true,
      items: [
        const ReleaseItem(
          title: 'Rutinas semanales y diarias interactivas',
          description:
              'Visualiza tus ejercicios asignados día por día con series, repeticiones, descansos y notas del entrenador.',
          type: ReleaseItemType.feature,
          audience: TargetAudience.all,
          icon: Icons.fitness_center,
        ),
        const ReleaseItem(
          title: 'Reproductor de video de técnica',
          description:
              'Aprende la técnica correcta de cada ejercicio directamente desde la app con videos en alta definición.',
          type: ReleaseItemType.feature,
          audience: TargetAudience.all,
          icon: Icons.play_circle_fill_outlined,
        ),
        const ReleaseItem(
          title: 'Sistema de Racha y Disciplina',
          description:
              'Registra tus entrenamientos consecutivos y mantén encendida la llama de tu racha diaria.',
          type: ReleaseItemType.feature,
          audience: TargetAudience.student,
          icon: Icons.local_fire_department,
        ),
        const ReleaseItem(
          title: 'Podio y Ranking en vivo',
          description:
              'Compite amistosamente con tus compañeros de gimnasio según tu constancia y puntos acumulados.',
          type: ReleaseItemType.feature,
          audience: TargetAudience.all,
          icon: Icons.emoji_events_outlined,
        ),
        const ReleaseItem(
          title: 'Vinculación rápida con Código QR',
          description:
              'Conéctate instantáneamente con tu coach escaneando su código QR exclusivo desde la app.',
          type: ReleaseItemType.improvement,
          audience: TargetAudience.student,
          icon: Icons.qr_code_scanner,
        ),
        const ReleaseItem(
          title: 'Interfaz oscura de alto rendimiento',
          description:
              'Diseño completamente optimizado para entrenamientos en sala con estética fluida y modo oscuro.',
          type: ReleaseItemType.ui,
          audience: TargetAudience.all,
          icon: Icons.dark_mode_outlined,
        ),
      ],
    ),
  ];

  /// Obtiene la lista completa de todas las versiones registradas.
  static List<ReleaseNote> get allReleases => List.unmodifiable(_releases);

  /// Versión en inglés del catálogo histórico de novedades.
  static final List<ReleaseNote> _releasesEn = [
    ReleaseNote(
      version: '1.0.0',
      buildNumber: 21,
      releaseDate: DateTime(2026, 12, 7),
      title: 'iPhone notifications fixed',
      subtitle:
          'Improved push notification registration and delivery on iOS devices.',
      isMajor: false,
      items: [
        const ReleaseItem(
          title: 'Fixed push notifications on iPhone',
          description:
              'Resolved the issue that prevented iPhone (iOS) devices from registering and receiving push notifications, and improved foreground alert handling.',
          type: ReleaseItemType.fix,
          audience: TargetAudience.all,
          icon: Icons.notifications_active_outlined,
        ),
      ],
    ),
    ReleaseNote(
      version: '1.0.0',
      buildNumber: 18,
      releaseDate: DateTime(2026, 12, 2),
      title: 'New language support & exercise improvements',
      subtitle:
          'You can now use PyrosFit in Spanish or English and enjoy a clearer, better-organized exercise catalog.',
      isMajor: false,
      items: [
        const ReleaseItem(
          title: 'PyrosFit now in Spanish & English',
          description:
              'Choose your preferred language right from your profile to browse the entire app your way.',
          type: ReleaseItemType.feature,
          audience: TargetAudience.all,
          icon: Icons.language,
        ),
        const ReleaseItem(
          title: 'Clearer exercise labels',
          description:
              'It is now easier to tell base library exercises apart from custom ones when building routines.',
          type: ReleaseItemType.improvement,
          audience: TargetAudience.all,
          icon: Icons.label_outline,
        ),
        const ReleaseItem(
          title: 'Exercise filtering & stability fixes',
          description:
              'Improved exercise organization so you always see only your catalog and the base library, along with general improvements.',
          type: ReleaseItemType.fix,
          audience: TargetAudience.all,
          icon: Icons.build_circle_outlined,
        ),
      ],
    ),
    ReleaseNote(
      version: '1.0.0',
      buildNumber: 17,
      releaseDate: DateTime(2026, 11, 25),
      title: 'Profile editing field updates',
      subtitle: '',
      isMajor: false,
      items: [
        const ReleaseItem(
          title: 'Fixed profile field editing bug',
          description:
              'Fixed a bug that prevented editing certain fields in the user profile.',
          type: ReleaseItemType.fix,
          audience: TargetAudience.all,
          icon: Icons.build_circle_outlined,
        ),
      ],
    ),
    ReleaseNote(
      version: '1.0.0',
      buildNumber: 16,
      releaseDate: DateTime(2026, 11, 16),
      title: 'Fixed YouTube video upload bug',
      subtitle: '',
      isMajor: false,
      items: [
        const ReleaseItem(
          title: 'Fixed video attachment bug',
          description:
              'Fixed an issue that prevented attaching a video or YouTube link when creating an exercise.',
          type: ReleaseItemType.fix,
          audience: TargetAudience.all,
          icon: Icons.build_circle_outlined,
        ),
      ],
    ),
    ReleaseNote(
      version: '1.0.0',
      buildNumber: 15,
      releaseDate: DateTime(2026, 11, 15),
      title: 'Account Deletion, Tickets & Suggestions, Payments',
      subtitle: '',
      isMajor: false,
      items: [
        const ReleaseItem(
          title: 'Added account and data deletion option',
          description: 'Delete account button added in Profile.',
          type: ReleaseItemType.improvement,
          audience: TargetAudience.all,
          icon: Icons.trending_up,
        ),
        const ReleaseItem(
          title: 'Added bug report and feedback section',
          description: 'Feedback & support button added in Profile.',
          type: ReleaseItemType.feature,
          audience: TargetAudience.all,
          icon: Icons.auto_awesome,
        ),
        const ReleaseItem(
          title: 'Payment inquiries and history',
          description: '',
          type: ReleaseItemType.feature,
          audience: TargetAudience.all,
          icon: Icons.auto_awesome,
        ),
      ],
    ),
    ReleaseNote(
      version: '1.0.0',
      buildNumber: 13,
      releaseDate: DateTime(2026, 11, 10),
      title: 'Anthropometric Data & Onboarding',
      subtitle: '',
      isMajor: false,
      items: [
        const ReleaseItem(
          title: 'Added extra anthropometric metrics in user profile',
          description: 'Additional body composition and metabolic metrics in Profile.',
          type: ReleaseItemType.improvement,
          audience: TargetAudience.all,
          icon: Icons.trending_up,
        ),
        const ReleaseItem(
          title: 'Added interactive tutorial and onboarding',
          description: '',
          type: ReleaseItemType.feature,
          audience: TargetAudience.all,
          icon: Icons.auto_awesome,
        ),
      ],
    ),
    ReleaseNote(
      version: '1.0.0',
      buildNumber: 12,
      releaseDate: DateTime(2026, 10, 30),
      title: 'Fixed bug on iOS devices',
      subtitle: 'Resolved an issue that prevented notifications on iOS devices.',
      isMajor: false,
      items: [
        const ReleaseItem(
          title: 'Notifications now available on iOS devices',
          description: 'Push notifications on iPhone are now fully functional.',
          type: ReleaseItemType.fix,
          audience: TargetAudience.all,
          icon: Icons.build_circle_outlined,
        ),
      ],
    ),
    ReleaseNote(
      version: '1.0.0',
      buildNumber: 8,
      releaseDate: DateTime(2026, 10, 21),
      title: "What's New & Notifications!",
      subtitle: 'User experience improvements and new tools for coaches.',
      isMajor: false,
      items: [
        const ReleaseItem(
          title: "What's New feed",
          description:
              'View the latest updates and improvements released in the app.',
          type: ReleaseItemType.feature,
          audience: TargetAudience.all,
          icon: Icons.auto_awesome,
        ),
        const ReleaseItem(
          title: 'Routine creation reminder for coaches',
          description:
              'Coaches now receive automatic reminders to prepare their clients’ routines on time.',
          type: ReleaseItemType.feature,
          audience: TargetAudience.coach,
          icon: Icons.notifications_active_outlined,
        ),
      ],
    ),
    ReleaseNote(
      version: '1.0.0',
      buildNumber: 7,
      releaseDate: DateTime(2026, 2, 20),
      title: 'Welcome to the new PyrosFit!',
      subtitle: 'The ultimate platform to take your training to the next level.',
      isMajor: true,
      items: [
        const ReleaseItem(
          title: 'Interactive weekly and daily routines',
          description:
              'View your assigned exercises day by day with sets, reps, rest times, and coach notes.',
          type: ReleaseItemType.feature,
          audience: TargetAudience.all,
          icon: Icons.fitness_center,
        ),
        const ReleaseItem(
          title: 'Technique video player',
          description:
              'Learn proper exercise form right inside the app with HD videos.',
          type: ReleaseItemType.feature,
          audience: TargetAudience.all,
          icon: Icons.play_circle_fill_outlined,
        ),
        const ReleaseItem(
          title: 'Streak & Discipline System',
          description:
              'Log consecutive workouts and keep your daily streak flame burning.',
          type: ReleaseItemType.feature,
          audience: TargetAudience.student,
          icon: Icons.local_fire_department,
        ),
        const ReleaseItem(
          title: 'Live Podium & Leaderboard',
          description:
              'Compete in a friendly way with your gym peers based on consistency and points.',
          type: ReleaseItemType.feature,
          audience: TargetAudience.all,
          icon: Icons.emoji_events_outlined,
        ),
        const ReleaseItem(
          title: 'Quick QR Code linking',
          description:
              'Connect instantly with your coach by scanning their exclusive QR code from the app.',
          type: ReleaseItemType.improvement,
          audience: TargetAudience.student,
          icon: Icons.qr_code_scanner,
        ),
        const ReleaseItem(
          title: 'High-performance dark interface',
          description:
              'Design fully optimized for gym workouts with a sleek aesthetic and dark mode.',
          type: ReleaseItemType.ui,
          audience: TargetAudience.all,
          icon: Icons.dark_mode_outlined,
        ),
      ],
    ),
  ];

  static String _normalizeLangCode(String langCode) {
    final base = langCode.trim().toLowerCase().split('_').first.split('-').first;
    return base == 'es' ? 'es' : 'en';
  }

  /// Obtiene la lista completa de versiones localizada según el código de idioma.
  static List<ReleaseNote> allReleasesForLocale(String langCode) =>
      List.unmodifiable(_normalizeLangCode(langCode) == 'es' ? _releases : _releasesEn);

  /// Obtiene la nota de lanzamiento más reciente localizada según el idioma.
  static ReleaseNote latestReleaseForLocale(String langCode) =>
      _normalizeLangCode(langCode) == 'es' ? _releases.first : _releasesEn.first;

  /// Devuelve la versión traducida de [note] si existe en el catálogo para [langCode].
  static ReleaseNote localizeRelease(ReleaseNote note, String langCode) {
    final targetList = _normalizeLangCode(langCode) == 'es' ? _releases : _releasesEn;
    return targetList
            .where((r) => r.fullVersion == note.fullVersion)
            .firstOrNull ??
        note;
  }

  /// Obtiene la nota de lanzamiento más reciente.
  static ReleaseNote get latestRelease => _releases.first;

  /// Busca las notas de una versión específica (ej. "1.0.0" o "1.0.0+8").
  static ReleaseNote? getByVersion(String version, {String langCode = 'es'}) {
    try {
      final list = _normalizeLangCode(langCode) == 'es' ? _releases : _releasesEn;
      final clean = version.replaceAll('v', '').trim();
      final exactMatch = list.where((r) => r.fullVersion == clean).firstOrNull;
      if (exactMatch != null) return exactMatch;

      final semver = clean.split('+').first;
      return list.firstWhere((r) => r.version == semver);
    } catch (_) {
      return null;
    }
  }

  /// Retorna las versiones que son posteriores a la última versión que vio el usuario.
  static List<ReleaseNote> getUnseenReleases(
    String? lastSeenVersion, {
    String langCode = 'es',
  }) {
    final list = _normalizeLangCode(langCode) == 'es' ? _releases : _releasesEn;
    if (lastSeenVersion == null || lastSeenVersion.isEmpty) {
      return [list.first];
    }

    final unseen = <ReleaseNote>[];
    for (final release in list) {
      if (release.fullVersion == lastSeenVersion || release.version == lastSeenVersion) {
        break;
      }
      if (compareVersions(release.fullVersion, lastSeenVersion) > 0) {
        unseen.add(release);
      }
    }

    return unseen;
  }

  /// Registra una nueva versión dinámicamente (por ejemplo, si se obtienen de una API remota en el futuro).
  static void registerRemoteRelease(ReleaseNote note) {
    final index = _releases.indexWhere((r) => r.fullVersion == note.fullVersion);
    if (index >= 0) {
      _releases[index] = note;
    } else {
      _releases.insert(0, note);
      _releases.sort((a, b) => compareVersions(b.fullVersion, a.fullVersion));
    }
  }

  /// Compara dos versiones semánticas (soporta tanto "1.0.1" como "1.0.0+8").
  /// Retorna > 0 si [v1] es mayor que [v2].
  /// Retorna < 0 si [v1] es menor que [v2].
  /// Retorna 0 si son iguales.
  static int compareVersions(String v1, String v2) {
    final v1Clean = v1.replaceAll('v', '').trim();
    final v2Clean = v2.replaceAll('v', '').trim();

    final v1Split = v1Clean.split('+');
    final v2Split = v2Clean.split('+');

    final v1Parts = v1Split[0].split('.').map((e) => int.tryParse(e) ?? 0).toList();
    final v2Parts = v2Split[0].split('.').map((e) => int.tryParse(e) ?? 0).toList();

    final maxLen = v1Parts.length > v2Parts.length ? v1Parts.length : v2Parts.length;

    for (int i = 0; i < maxLen; i++) {
      final p1 = i < v1Parts.length ? v1Parts[i] : 0;
      final p2 = i < v2Parts.length ? v2Parts[i] : 0;

      if (p1 > p2) return 1;
      if (p1 < p2) return -1;
    }

    // Si los componentes semánticos son iguales (ej. 1.0.0 vs 1.0.0), comparamos el build number
    final b1 = v1Split.length > 1 ? (int.tryParse(v1Split[1]) ?? 0) : 0;
    final b2 = v2Split.length > 1 ? (int.tryParse(v2Split[1]) ?? 0) : 0;

    if (b1 > b2) return 1;
    if (b1 < b2) return -1;

    return 0;
  }
}

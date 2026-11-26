import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es')
  ];

  /// No description provided for @commonCancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get commonCancel;

  /// No description provided for @commonSave.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get commonSave;

  /// No description provided for @commonConfirm.
  ///
  /// In es, this message translates to:
  /// **'Confirmar'**
  String get commonConfirm;

  /// No description provided for @commonRetry.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get commonRetry;

  /// No description provided for @commonClose.
  ///
  /// In es, this message translates to:
  /// **'Cerrar'**
  String get commonClose;

  /// No description provided for @commonDelete.
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get commonDelete;

  /// No description provided for @commonEdit.
  ///
  /// In es, this message translates to:
  /// **'Editar'**
  String get commonEdit;

  /// No description provided for @commonLoading.
  ///
  /// In es, this message translates to:
  /// **'Cargando...'**
  String get commonLoading;

  /// No description provided for @commonError.
  ///
  /// In es, this message translates to:
  /// **'Error'**
  String get commonError;

  /// No description provided for @commonUnderstood.
  ///
  /// In es, this message translates to:
  /// **'Entendido'**
  String get commonUnderstood;

  /// No description provided for @commonComingSoon.
  ///
  /// In es, this message translates to:
  /// **'Próximamente'**
  String get commonComingSoon;

  /// No description provided for @navHome.
  ///
  /// In es, this message translates to:
  /// **'Inicio'**
  String get navHome;

  /// No description provided for @navClients.
  ///
  /// In es, this message translates to:
  /// **'Clientes'**
  String get navClients;

  /// No description provided for @navRoutine.
  ///
  /// In es, this message translates to:
  /// **'Rutina'**
  String get navRoutine;

  /// No description provided for @navRanking.
  ///
  /// In es, this message translates to:
  /// **'Podio'**
  String get navRanking;

  /// No description provided for @navProfile.
  ///
  /// In es, this message translates to:
  /// **'Perfil'**
  String get navProfile;

  /// No description provided for @languageTitle.
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get languageTitle;

  /// No description provided for @languageDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar idioma'**
  String get languageDialogTitle;

  /// No description provided for @languageAuto.
  ///
  /// In es, this message translates to:
  /// **'Automático (según región)'**
  String get languageAuto;

  /// No description provided for @languageAutoSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Usa el idioma configurado en tu dispositivo'**
  String get languageAutoSubtitle;

  /// No description provided for @languageSpanish.
  ///
  /// In es, this message translates to:
  /// **'Español'**
  String get languageSpanish;

  /// No description provided for @languageEnglish.
  ///
  /// In es, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @profileAccountSecurity.
  ///
  /// In es, this message translates to:
  /// **'Cuenta y Seguridad'**
  String get profileAccountSecurity;

  /// No description provided for @profileUserRole.
  ///
  /// In es, this message translates to:
  /// **'Rol de usuario'**
  String get profileUserRole;

  /// No description provided for @profileRoleCoach.
  ///
  /// In es, this message translates to:
  /// **'Entrenador (Coach)'**
  String get profileRoleCoach;

  /// No description provided for @profileRoleStudent.
  ///
  /// In es, this message translates to:
  /// **'Alumno'**
  String get profileRoleStudent;

  /// No description provided for @profileMember.
  ///
  /// In es, this message translates to:
  /// **'Miembro'**
  String get profileMember;

  /// No description provided for @profileMemberSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Gestiona tu membresía'**
  String get profileMemberSubtitle;

  /// No description provided for @profileSupport.
  ///
  /// In es, this message translates to:
  /// **'Soporte y Reportar Bug'**
  String get profileSupport;

  /// No description provided for @profileSupportSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Enviar un reporte de error o sugerencia'**
  String get profileSupportSubtitle;

  /// No description provided for @profileTerms.
  ///
  /// In es, this message translates to:
  /// **'Términos & Privacidad'**
  String get profileTerms;

  /// No description provided for @profileTermsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Condiciones de servicio y política de datos'**
  String get profileTermsSubtitle;

  /// No description provided for @profileDeleteAccount.
  ///
  /// In es, this message translates to:
  /// **'Dar de baja mi cuenta'**
  String get profileDeleteAccount;

  /// No description provided for @profileDeleteAccountSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Eliminar permanentemente tu cuenta y datos'**
  String get profileDeleteAccountSubtitle;

  /// No description provided for @profileLogout.
  ///
  /// In es, this message translates to:
  /// **'Cerrar sesión'**
  String get profileLogout;

  /// No description provided for @supportTitleTicket.
  ///
  /// In es, this message translates to:
  /// **'Soporte y Reporte de Bugs'**
  String get supportTitleTicket;

  /// No description provided for @supportTitleDelete.
  ///
  /// In es, this message translates to:
  /// **'Dar de baja mi cuenta'**
  String get supportTitleDelete;

  /// No description provided for @supportTitlePayments.
  ///
  /// In es, this message translates to:
  /// **'Pagos'**
  String get supportTitlePayments;

  /// No description provided for @supportReload.
  ///
  /// In es, this message translates to:
  /// **'Recargar'**
  String get supportReload;

  /// No description provided for @supportLoadErrorTitle.
  ///
  /// In es, this message translates to:
  /// **'No se pudo cargar el portal de soporte'**
  String get supportLoadErrorTitle;

  /// No description provided for @supportLoadErrorSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Verifica tu conexión a internet e intenta nuevamente.'**
  String get supportLoadErrorSubtitle;

  /// No description provided for @supportLoadingPortal.
  ///
  /// In es, this message translates to:
  /// **'Abriendo portal...'**
  String get supportLoadingPortal;

  /// No description provided for @errorTitle.
  ///
  /// In es, this message translates to:
  /// **'Algo salió mal'**
  String get errorTitle;

  /// No description provided for @errorSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Ocurrió un error inesperado. Por favor, intenta nuevamente.'**
  String get errorSubtitle;

  /// No description provided for @errorTryAgain.
  ///
  /// In es, this message translates to:
  /// **'Intentar de nuevo'**
  String get errorTryAgain;

  /// No description provided for @errorGoHome.
  ///
  /// In es, this message translates to:
  /// **'Ir al inicio'**
  String get errorGoHome;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}

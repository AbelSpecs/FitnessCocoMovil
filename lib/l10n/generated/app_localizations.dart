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

  /// No description provided for @commonLoadingShort.
  ///
  /// In es, this message translates to:
  /// **'Cargando'**
  String get commonLoadingShort;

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

  /// No description provided for @commonSend.
  ///
  /// In es, this message translates to:
  /// **'Enviar'**
  String get commonSend;

  /// No description provided for @commonSending.
  ///
  /// In es, this message translates to:
  /// **'Enviando...'**
  String get commonSending;

  /// No description provided for @commonNext.
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get commonNext;

  /// No description provided for @commonPrevious.
  ///
  /// In es, this message translates to:
  /// **'Anterior'**
  String get commonPrevious;

  /// No description provided for @commonRequiredField.
  ///
  /// In es, this message translates to:
  /// **'Campo requerido'**
  String get commonRequiredField;

  /// No description provided for @commonCopyright.
  ///
  /// In es, this message translates to:
  /// **'© {year} PyrosFit. Todos los derechos reservados.'**
  String commonCopyright(int year);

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

  /// No description provided for @authLoginSuccess.
  ///
  /// In es, this message translates to:
  /// **'¡Logueado con éxito!'**
  String get authLoginSuccess;

  /// No description provided for @authLoginTitle.
  ///
  /// In es, this message translates to:
  /// **'Iniciar Sesión'**
  String get authLoginTitle;

  /// No description provided for @authLoginSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Ingresa tus credenciales para continuar'**
  String get authLoginSubtitle;

  /// No description provided for @authUsernameLabel.
  ///
  /// In es, this message translates to:
  /// **'Usuario'**
  String get authUsernameLabel;

  /// No description provided for @authUsernameHint.
  ///
  /// In es, this message translates to:
  /// **'usuario'**
  String get authUsernameHint;

  /// No description provided for @authPasswordLabel.
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get authPasswordLabel;

  /// No description provided for @authForgotPasswordLink.
  ///
  /// In es, this message translates to:
  /// **'¿Olvidaste tu contraseña?'**
  String get authForgotPasswordLink;

  /// No description provided for @authAcceptTermsPrefix.
  ///
  /// In es, this message translates to:
  /// **'He leído y acepto los '**
  String get authAcceptTermsPrefix;

  /// No description provided for @authTermsAndConditions.
  ///
  /// In es, this message translates to:
  /// **'Términos y Condiciones'**
  String get authTermsAndConditions;

  /// No description provided for @authAcceptTermsAnd.
  ///
  /// In es, this message translates to:
  /// **' y la '**
  String get authAcceptTermsAnd;

  /// No description provided for @authPrivacyPolicy.
  ///
  /// In es, this message translates to:
  /// **'Política de Privacidad'**
  String get authPrivacyPolicy;

  /// No description provided for @authSignInButton.
  ///
  /// In es, this message translates to:
  /// **'Ingresar'**
  String get authSignInButton;

  /// No description provided for @authAreYouCoach.
  ///
  /// In es, this message translates to:
  /// **'¿Eres entrenador? '**
  String get authAreYouCoach;

  /// No description provided for @authRegisterHere.
  ///
  /// In es, this message translates to:
  /// **'Regístrate Aquí'**
  String get authRegisterHere;

  /// No description provided for @authWantToTrain.
  ///
  /// In es, this message translates to:
  /// **'¿Quieres entrenar? '**
  String get authWantToTrain;

  /// No description provided for @authCreateAccountHere.
  ///
  /// In es, this message translates to:
  /// **'Crea tu cuenta Aquí'**
  String get authCreateAccountHere;

  /// No description provided for @authClientInviteNote.
  ///
  /// In es, this message translates to:
  /// **'* Si eres cliente, pídele a tu entrenador que te comparta el link de registro.'**
  String get authClientInviteNote;

  /// No description provided for @authRegisterCoachTitle.
  ///
  /// In es, this message translates to:
  /// **'Crear Cuenta'**
  String get authRegisterCoachTitle;

  /// No description provided for @authRegisterStudentTitle.
  ///
  /// In es, this message translates to:
  /// **'Información Personal'**
  String get authRegisterStudentTitle;

  /// No description provided for @authRegisterStudentSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Cuéntanos sobre ti para personalizar tu entrenamiento'**
  String get authRegisterStudentSubtitle;

  /// No description provided for @authRegisterSuccessTitle.
  ///
  /// In es, this message translates to:
  /// **'¡Registro exitoso!'**
  String get authRegisterSuccessTitle;

  /// No description provided for @authRegisterCoachSuccessMessage.
  ///
  /// In es, this message translates to:
  /// **'Gracias {firstName}, tu cuenta de entrenador ha sido creada correctamente. Ya puedes iniciar sesión.'**
  String authRegisterCoachSuccessMessage(String firstName);

  /// No description provided for @authRegisterStudentSuccessMessage.
  ///
  /// In es, this message translates to:
  /// **'Gracias {firstName}, tus datos se han registrado correctamente. Ya puedes iniciar sesión.'**
  String authRegisterStudentSuccessMessage(String firstName);

  /// No description provided for @authRegisterUserIdError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo obtener el identificador del usuario registrado.'**
  String get authRegisterUserIdError;

  /// No description provided for @authRegisterButton.
  ///
  /// In es, this message translates to:
  /// **'Registrar'**
  String get authRegisterButton;

  /// No description provided for @authAlreadyHaveAccount.
  ///
  /// In es, this message translates to:
  /// **'¿Ya tienes cuenta? '**
  String get authAlreadyHaveAccount;

  /// No description provided for @authSignInLink.
  ///
  /// In es, this message translates to:
  /// **'Inicia sesión'**
  String get authSignInLink;

  /// No description provided for @authStep1Title.
  ///
  /// In es, this message translates to:
  /// **'Paso 1 de {total}: Información básica'**
  String authStep1Title(int total);

  /// No description provided for @authStep2Title.
  ///
  /// In es, this message translates to:
  /// **'Paso 2 de {total}: Información adicional'**
  String authStep2Title(int total);

  /// No description provided for @authStep3Title.
  ///
  /// In es, this message translates to:
  /// **'Paso 3 de 3: Entrenamiento'**
  String get authStep3Title;

  /// No description provided for @authFirstNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get authFirstNameLabel;

  /// No description provided for @authLastNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Apellido'**
  String get authLastNameLabel;

  /// No description provided for @authEmailLabel.
  ///
  /// In es, this message translates to:
  /// **'Email'**
  String get authEmailLabel;

  /// No description provided for @authEmailHint.
  ///
  /// In es, this message translates to:
  /// **'tu@email.com'**
  String get authEmailHint;

  /// No description provided for @authUsernameInputHint.
  ///
  /// In es, this message translates to:
  /// **'Nombre de usuario'**
  String get authUsernameInputHint;

  /// No description provided for @authConfirmPasswordLabel.
  ///
  /// In es, this message translates to:
  /// **'Confirmar Contraseña'**
  String get authConfirmPasswordLabel;

  /// No description provided for @authBirthdateLabel.
  ///
  /// In es, this message translates to:
  /// **'Fecha de Nacimiento'**
  String get authBirthdateLabel;

  /// No description provided for @authBirthdateHint.
  ///
  /// In es, this message translates to:
  /// **'Selecciona tu fecha'**
  String get authBirthdateHint;

  /// No description provided for @authCountryLabel.
  ///
  /// In es, this message translates to:
  /// **'País'**
  String get authCountryLabel;

  /// No description provided for @authCountryHint.
  ///
  /// In es, this message translates to:
  /// **'Selecciona tu país'**
  String get authCountryHint;

  /// No description provided for @authCityLabel.
  ///
  /// In es, this message translates to:
  /// **'Ciudad'**
  String get authCityLabel;

  /// No description provided for @authCityHint.
  ///
  /// In es, this message translates to:
  /// **'Selecciona la ciudad'**
  String get authCityHint;

  /// No description provided for @authPhoneLabel.
  ///
  /// In es, this message translates to:
  /// **'Teléfono'**
  String get authPhoneLabel;

  /// No description provided for @authAddressLabel.
  ///
  /// In es, this message translates to:
  /// **'Dirección'**
  String get authAddressLabel;

  /// No description provided for @authWeightKgLabel.
  ///
  /// In es, this message translates to:
  /// **'Peso (kg)'**
  String get authWeightKgLabel;

  /// No description provided for @authGoalsLabel.
  ///
  /// In es, this message translates to:
  /// **'Objetivos'**
  String get authGoalsLabel;

  /// No description provided for @goalMuscle.
  ///
  /// In es, this message translates to:
  /// **'Ganancia muscular'**
  String get goalMuscle;

  /// No description provided for @goalFatLoss.
  ///
  /// In es, this message translates to:
  /// **'Perder grasa'**
  String get goalFatLoss;

  /// No description provided for @goalStrength.
  ///
  /// In es, this message translates to:
  /// **'Ganar fuerza'**
  String get goalStrength;

  /// No description provided for @goalEndurance.
  ///
  /// In es, this message translates to:
  /// **'Ganar resistencia'**
  String get goalEndurance;

  /// No description provided for @authErrFirstNameRequired.
  ///
  /// In es, this message translates to:
  /// **'El nombre es obligatorio'**
  String get authErrFirstNameRequired;

  /// No description provided for @authErrLastNameRequired.
  ///
  /// In es, this message translates to:
  /// **'El apellido es obligatorio'**
  String get authErrLastNameRequired;

  /// No description provided for @authErrEmailRequired.
  ///
  /// In es, this message translates to:
  /// **'El email es obligatorio'**
  String get authErrEmailRequired;

  /// No description provided for @authErrEmailInvalid.
  ///
  /// In es, this message translates to:
  /// **'Introduce un correo electrónico válido'**
  String get authErrEmailInvalid;

  /// No description provided for @authErrUsernameRequired.
  ///
  /// In es, this message translates to:
  /// **'El usuario es obligatorio'**
  String get authErrUsernameRequired;

  /// No description provided for @authErrPasswordMismatch.
  ///
  /// In es, this message translates to:
  /// **'Las contraseñas no coinciden'**
  String get authErrPasswordMismatch;

  /// No description provided for @authErrPasswordMinLength.
  ///
  /// In es, this message translates to:
  /// **'La contraseña debe tener al menos 8 caracteres'**
  String get authErrPasswordMinLength;

  /// No description provided for @authErrBirthdateRequired.
  ///
  /// In es, this message translates to:
  /// **'Selecciona una fecha de nacimiento'**
  String get authErrBirthdateRequired;

  /// No description provided for @authErrBirthdateInvalid.
  ///
  /// In es, this message translates to:
  /// **'Ingresa una fecha de nacimiento válida'**
  String get authErrBirthdateInvalid;

  /// No description provided for @authErrCountryRequired.
  ///
  /// In es, this message translates to:
  /// **'Selecciona un país'**
  String get authErrCountryRequired;

  /// No description provided for @authErrCityRequired.
  ///
  /// In es, this message translates to:
  /// **'Selecciona una ciudad'**
  String get authErrCityRequired;

  /// No description provided for @authErrPhoneCodeRequired.
  ///
  /// In es, this message translates to:
  /// **'El código de teléfono es obligatorio'**
  String get authErrPhoneCodeRequired;

  /// No description provided for @authErrPhoneRequired.
  ///
  /// In es, this message translates to:
  /// **'El teléfono es obligatorio'**
  String get authErrPhoneRequired;

  /// No description provided for @authErrPhoneDigits.
  ///
  /// In es, this message translates to:
  /// **'El número de teléfono debe tener {digits} dígitos para {country}'**
  String authErrPhoneDigits(int digits, String country);

  /// No description provided for @authErrSelectedCountry.
  ///
  /// In es, this message translates to:
  /// **'el país seleccionado'**
  String get authErrSelectedCountry;

  /// No description provided for @authErrAddressRequired.
  ///
  /// In es, this message translates to:
  /// **'La dirección es obligatoria'**
  String get authErrAddressRequired;

  /// No description provided for @authErrWeightRange.
  ///
  /// In es, this message translates to:
  /// **'El peso debe estar entre 30 y 300 kg'**
  String get authErrWeightRange;

  /// No description provided for @authErrGoalRequired.
  ///
  /// In es, this message translates to:
  /// **'Debes seleccionar un objetivo'**
  String get authErrGoalRequired;

  /// No description provided for @authForgotHeader.
  ///
  /// In es, this message translates to:
  /// **'RECUPERACIÓN DE CONTRASEÑA'**
  String get authForgotHeader;

  /// No description provided for @authForgotTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Olvidaste tu contraseña?'**
  String get authForgotTitle;

  /// No description provided for @authForgotSubtitle.
  ///
  /// In es, this message translates to:
  /// **'No te preocupes. Ingresa tu correo electrónico y te enviaremos un enlace seguro para restablecerla.'**
  String get authForgotSubtitle;

  /// No description provided for @authForgotEmailLabel.
  ///
  /// In es, this message translates to:
  /// **'CORREO ELECTRÓNICO'**
  String get authForgotEmailLabel;

  /// No description provided for @authForgotEmailHint.
  ///
  /// In es, this message translates to:
  /// **'tu@correo.com'**
  String get authForgotEmailHint;

  /// No description provided for @authForgotEmailEmpty.
  ///
  /// In es, this message translates to:
  /// **'Por favor ingresa tu correo electrónico'**
  String get authForgotEmailEmpty;

  /// No description provided for @authForgotEmailInvalid.
  ///
  /// In es, this message translates to:
  /// **'Ingresa un correo electrónico válido'**
  String get authForgotEmailInvalid;

  /// No description provided for @authForgotSendLink.
  ///
  /// In es, this message translates to:
  /// **'Enviar enlace de recuperación'**
  String get authForgotSendLink;

  /// No description provided for @authForgotBackToLogin.
  ///
  /// In es, this message translates to:
  /// **'Volver a Iniciar Sesión'**
  String get authForgotBackToLogin;

  /// No description provided for @authForgotResendSuccess.
  ///
  /// In es, this message translates to:
  /// **'Correo de recuperación reenviado con éxito.'**
  String get authForgotResendSuccess;

  /// No description provided for @authForgotEmailSentBadge.
  ///
  /// In es, this message translates to:
  /// **'CORREO ENVIADO'**
  String get authForgotEmailSentBadge;

  /// No description provided for @authForgotCheckInboxTitle.
  ///
  /// In es, this message translates to:
  /// **'¡Revisa tu bandeja!'**
  String get authForgotCheckInboxTitle;

  /// No description provided for @authForgotCheckInboxSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Hemos enviado un mensaje a {email} con el enlace seguro para restablecer tu contraseña.'**
  String authForgotCheckInboxSubtitle(String email);

  /// No description provided for @authForgotLinkValidityTitle.
  ///
  /// In es, this message translates to:
  /// **'Vigencia del enlace:'**
  String get authForgotLinkValidityTitle;

  /// No description provided for @authForgotLinkValidityDesc.
  ///
  /// In es, this message translates to:
  /// **'Por motivos de seguridad, el enlace expirará en 2 horas. Si no lo encuentras en tu bandeja principal, revisa tu carpeta de Spam.'**
  String get authForgotLinkValidityDesc;

  /// No description provided for @authForgotResendCountdown.
  ///
  /// In es, this message translates to:
  /// **'Reenviar en ({seconds}s)'**
  String authForgotResendCountdown(int seconds);

  /// No description provided for @authForgotResendPrompt.
  ///
  /// In es, this message translates to:
  /// **'¿No recibiste el correo? Reenviar'**
  String get authForgotResendPrompt;

  /// No description provided for @authForgotBackToSignIn.
  ///
  /// In es, this message translates to:
  /// **'Volver al Inicio de Sesión'**
  String get authForgotBackToSignIn;

  /// No description provided for @authResetHeader.
  ///
  /// In es, this message translates to:
  /// **'RESTABLECER CONTRASEÑA'**
  String get authResetHeader;

  /// No description provided for @authResetTitle.
  ///
  /// In es, this message translates to:
  /// **'Crea tu nueva contraseña'**
  String get authResetTitle;

  /// No description provided for @authResetSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu nueva clave de acceso para tu cuenta de PyrosFit.'**
  String get authResetSubtitle;

  /// No description provided for @authResetMissingToken.
  ///
  /// In es, this message translates to:
  /// **'El enlace no contiene el token o código de restablecimiento requerido.'**
  String get authResetMissingToken;

  /// No description provided for @authResetNewPasswordLabel.
  ///
  /// In es, this message translates to:
  /// **'NUEVA CONTRASEÑA'**
  String get authResetNewPasswordLabel;

  /// No description provided for @authResetMinLengthHint.
  ///
  /// In es, this message translates to:
  /// **'Mínimo 8 caracteres'**
  String get authResetMinLengthHint;

  /// No description provided for @authResetStrongPasswordHint.
  ///
  /// In es, this message translates to:
  /// **'Incluye mayúsculas y números (recomendado)'**
  String get authResetStrongPasswordHint;

  /// No description provided for @authResetConfirmPasswordLabel.
  ///
  /// In es, this message translates to:
  /// **'CONFIRMAR CONTRASEÑA'**
  String get authResetConfirmPasswordLabel;

  /// No description provided for @authResetPasswordsMatch.
  ///
  /// In es, this message translates to:
  /// **'Coinciden'**
  String get authResetPasswordsMatch;

  /// No description provided for @authResetRepeatPasswordHint.
  ///
  /// In es, this message translates to:
  /// **'Repite la contraseña'**
  String get authResetRepeatPasswordHint;

  /// No description provided for @authResetUpdating.
  ///
  /// In es, this message translates to:
  /// **'Actualizando contraseña...'**
  String get authResetUpdating;

  /// No description provided for @authResetButton.
  ///
  /// In es, this message translates to:
  /// **'Restablecer Contraseña'**
  String get authResetButton;

  /// No description provided for @authResetRemembered.
  ///
  /// In es, this message translates to:
  /// **'¿Recordaste tu clave? '**
  String get authResetRemembered;

  /// No description provided for @authResetSuccessBadge.
  ///
  /// In es, this message translates to:
  /// **'CAMBIO CONFIRMADO'**
  String get authResetSuccessBadge;

  /// No description provided for @authResetSuccessTitle.
  ///
  /// In es, this message translates to:
  /// **'¡Contraseña actualizada!'**
  String get authResetSuccessTitle;

  /// No description provided for @authResetSuccessSubtitle.
  ///
  /// In es, this message translates to:
  /// **'La contraseña de tu cuenta PyrosFit ha sido cambiada exitosamente. Ya puedes iniciar sesión con tu nueva clave de acceso.'**
  String get authResetSuccessSubtitle;

  /// No description provided for @authResetInvalidBadge.
  ///
  /// In es, this message translates to:
  /// **'ENLACE NO VÁLIDO'**
  String get authResetInvalidBadge;

  /// No description provided for @authResetInvalidTitle.
  ///
  /// In es, this message translates to:
  /// **'Enlace no válido o expirado'**
  String get authResetInvalidTitle;

  /// No description provided for @authResetInvalidDefault.
  ///
  /// In es, this message translates to:
  /// **'El enlace para restablecer tu contraseña ha caducado (vigencia de 2 horas) o ya fue utilizado anteriormente.'**
  String get authResetInvalidDefault;

  /// No description provided for @authResetRequestNewLink.
  ///
  /// In es, this message translates to:
  /// **'Solicitar nuevo enlace'**
  String get authResetRequestNewLink;

  /// No description provided for @authConfirmHeader.
  ///
  /// In es, this message translates to:
  /// **'ACTIVACIÓN DE CUENTA'**
  String get authConfirmHeader;

  /// No description provided for @authConfirmMissingToken.
  ///
  /// In es, this message translates to:
  /// **'El enlace no contiene el token o código de activación requerido.'**
  String get authConfirmMissingToken;

  /// No description provided for @authConfirmExpiredDefault.
  ///
  /// In es, this message translates to:
  /// **'El enlace de activación ha expirado o ya ha sido utilizado.'**
  String get authConfirmExpiredDefault;

  /// No description provided for @authConfirmValidatingTitle.
  ///
  /// In es, this message translates to:
  /// **'Validando tu cuenta...'**
  String get authConfirmValidatingTitle;

  /// No description provided for @authConfirmValidatingSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Estamos verificando tu enlace de activación en nuestros servidores. Solo tomará unos segundos.'**
  String get authConfirmValidatingSubtitle;

  /// No description provided for @authConfirmProcessing.
  ///
  /// In es, this message translates to:
  /// **'Procesando confirmación segura'**
  String get authConfirmProcessing;

  /// No description provided for @authConfirmSuccessBadge.
  ///
  /// In es, this message translates to:
  /// **'Cuenta Verificada'**
  String get authConfirmSuccessBadge;

  /// No description provided for @authConfirmSuccessTitle.
  ///
  /// In es, this message translates to:
  /// **'¡Tu cuenta ha sido validada!'**
  String get authConfirmSuccessTitle;

  /// No description provided for @authConfirmSuccessSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Tu dirección de correo ha sido confirmada con éxito. Ya puedes iniciar sesión con tus credenciales y acceder a tus entrenamientos.'**
  String get authConfirmSuccessSubtitle;

  /// No description provided for @authConfirmErrorBadge.
  ///
  /// In es, this message translates to:
  /// **'Enlace No Válido'**
  String get authConfirmErrorBadge;

  /// No description provided for @authConfirmErrorDefault24h.
  ///
  /// In es, this message translates to:
  /// **'El enlace de activación ha caducado (límite de 24 horas) o ya ha sido utilizado para validar tu cuenta.'**
  String get authConfirmErrorDefault24h;

  /// No description provided for @authConfirmGoToLogin.
  ///
  /// In es, this message translates to:
  /// **'Ir al Inicio de Sesión'**
  String get authConfirmGoToLogin;

  /// No description provided for @authConfirmCreateNewAccount.
  ///
  /// In es, this message translates to:
  /// **'Crear una nueva cuenta'**
  String get authConfirmCreateNewAccount;

  /// No description provided for @homeTooltipWhatsNew.
  ///
  /// In es, this message translates to:
  /// **'Novedades de la versión'**
  String get homeTooltipWhatsNew;

  /// No description provided for @homeTooltipTour.
  ///
  /// In es, this message translates to:
  /// **'Ver tour interactivo'**
  String get homeTooltipTour;

  /// No description provided for @homeMenuProfile.
  ///
  /// In es, this message translates to:
  /// **'Mi Perfil'**
  String get homeMenuProfile;

  /// No description provided for @homeMenuReleaseNotes.
  ///
  /// In es, this message translates to:
  /// **'Historial de Novedades'**
  String get homeMenuReleaseNotes;

  /// No description provided for @dashboardGreeting.
  ///
  /// In es, this message translates to:
  /// **'¡Hola,'**
  String get dashboardGreeting;

  /// No description provided for @dashboardRestDay.
  ///
  /// In es, this message translates to:
  /// **'Descanso'**
  String get dashboardRestDay;

  /// No description provided for @dashboardTourStreakTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu Racha y Escudos'**
  String get dashboardTourStreakTitle;

  /// No description provided for @dashboardTourStreakDesc.
  ///
  /// In es, this message translates to:
  /// **'Lleva la cuenta de tus días consecutivos entrenando, tu récord de peso y usa tus Escudos de Hielo para proteger tu racha si descansas.'**
  String get dashboardTourStreakDesc;

  /// No description provided for @dashboardTourRoutineTitle.
  ///
  /// In es, this message translates to:
  /// **'Rutina del Día'**
  String get dashboardTourRoutineTitle;

  /// No description provided for @dashboardTourRoutineDesc.
  ///
  /// In es, this message translates to:
  /// **'Pulsa aquí para ingresar directamente a tu sesión de hoy, marcar tus repeticiones y registrar tus récords personales.'**
  String get dashboardTourRoutineDesc;

  /// No description provided for @dashboardTourActivityTitle.
  ///
  /// In es, this message translates to:
  /// **'Historial de Entrenamientos'**
  String get dashboardTourActivityTitle;

  /// No description provided for @dashboardTourActivityDesc.
  ///
  /// In es, this message translates to:
  /// **'Revisa tus sesiones completadas previamente y comprueba tu constancia en el gimnasio semana a semana.'**
  String get dashboardTourActivityDesc;

  /// No description provided for @dashboardRoutineCompleted.
  ///
  /// In es, this message translates to:
  /// **'Rutina completada ✅'**
  String get dashboardRoutineCompleted;

  /// No description provided for @dashboardCompleteTodayRoutine.
  ///
  /// In es, this message translates to:
  /// **'Completar Rutina de Hoy 💪'**
  String get dashboardCompleteTodayRoutine;

  /// No description provided for @dashboardRecentActivity.
  ///
  /// In es, this message translates to:
  /// **'ACTIVIDAD RECIENTE'**
  String get dashboardRecentActivity;

  /// No description provided for @dashboardNoRecentActivity.
  ///
  /// In es, this message translates to:
  /// **'No existen actividades recientes'**
  String get dashboardNoRecentActivity;

  /// No description provided for @dashboardThisWeek.
  ///
  /// In es, this message translates to:
  /// **'ESTA SEMANA'**
  String get dashboardThisWeek;

  /// No description provided for @dashboardPlan.
  ///
  /// In es, this message translates to:
  /// **'Plan'**
  String get dashboardPlan;

  /// No description provided for @dashboardShieldActivated.
  ///
  /// In es, this message translates to:
  /// **'¡Escudo de Hielo activado! Tu racha está protegida ante inactividad 🛡️❄️'**
  String get dashboardShieldActivated;

  /// No description provided for @dashboardShieldError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo usar el escudo de hielo. Intenta nuevamente.'**
  String get dashboardShieldError;

  /// No description provided for @streakMaxWeight.
  ///
  /// In es, this message translates to:
  /// **'Peso Máx'**
  String get streakMaxWeight;

  /// No description provided for @streakIceShieldsTitle.
  ///
  /// In es, this message translates to:
  /// **'Escudos de Hielo 🛡️'**
  String get streakIceShieldsTitle;

  /// No description provided for @streakIceShieldsDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'Escudos de Hielo 🛡️❄️'**
  String get streakIceShieldsDialogTitle;

  /// No description provided for @streakIceShieldsHas.
  ///
  /// In es, this message translates to:
  /// **'Protegen tu racha ante un día de inactividad'**
  String get streakIceShieldsHas;

  /// No description provided for @streakIceShieldsNone.
  ///
  /// In es, this message translates to:
  /// **'No tienes escudos disponibles en este momento'**
  String get streakIceShieldsNone;

  /// No description provided for @streakIceShieldsAvail.
  ///
  /// In es, this message translates to:
  /// **'{count} disp.'**
  String streakIceShieldsAvail(int count);

  /// No description provided for @streakDaysToNextTier.
  ///
  /// In es, this message translates to:
  /// **'{days} días para {label} · {percent}%'**
  String streakDaysToNextTier(int days, String label, int percent);

  /// No description provided for @streakMaxTier.
  ///
  /// In es, this message translates to:
  /// **'Nivel máximo: {label} 🔥'**
  String streakMaxTier(String label);

  /// No description provided for @streakTodayFocusPrefix.
  ///
  /// In es, this message translates to:
  /// **'Hoy te toca '**
  String get streakTodayFocusPrefix;

  /// No description provided for @streakTodayExercisesCount.
  ///
  /// In es, this message translates to:
  /// **' · {count} ejercicios.'**
  String streakTodayExercisesCount(int count);

  /// No description provided for @streakDaysInARow.
  ///
  /// In es, this message translates to:
  /// **'Días Seguidos'**
  String get streakDaysInARow;

  /// No description provided for @streakCelebrationTitle.
  ///
  /// In es, this message translates to:
  /// **'¡Racha Incrementada a {streak} días! 🔥'**
  String streakCelebrationTitle(int streak);

  /// No description provided for @streakCelebrationSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Sigues encendido, {name}. Mantén el fuego mañana también.'**
  String streakCelebrationSubtitle(String name);

  /// No description provided for @streakCelebrationButton.
  ///
  /// In es, this message translates to:
  /// **'¡Vamos!'**
  String get streakCelebrationButton;

  /// No description provided for @streakShieldHavePrefix.
  ///
  /// In es, this message translates to:
  /// **'Tienes '**
  String get streakShieldHavePrefix;

  /// No description provided for @streakShieldAvailableCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 escudo disponible} other{{count} escudos disponibles}}'**
  String streakShieldAvailableCount(int count);

  /// No description provided for @streakShieldMiddle.
  ///
  /// In es, this message translates to:
  /// **'. Al activar un escudo, tu racha de '**
  String get streakShieldMiddle;

  /// No description provided for @streakShieldDaysCount.
  ///
  /// In es, this message translates to:
  /// **'{streak} días'**
  String streakShieldDaysCount(int streak);

  /// No description provided for @streakShieldSuffix.
  ///
  /// In es, this message translates to:
  /// **' no se romperá si hoy o mañana no puedes entrenar.'**
  String get streakShieldSuffix;

  /// No description provided for @streakShieldEmptyDesc.
  ///
  /// In es, this message translates to:
  /// **'No te quedan escudos disponibles. Sigue entrenando y alcanzando nuevos hitos de racha para desbloquear más escudos.'**
  String get streakShieldEmptyDesc;

  /// No description provided for @streakActivateShieldButton.
  ///
  /// In es, this message translates to:
  /// **'Activar Escudo 🛡️'**
  String get streakActivateShieldButton;

  /// No description provided for @coachPanelTag.
  ///
  /// In es, this message translates to:
  /// **'COACH PANEL'**
  String get coachPanelTag;

  /// No description provided for @coachRadarTitle.
  ///
  /// In es, this message translates to:
  /// **'Radar de Riesgo de Abandono'**
  String get coachRadarTitle;

  /// No description provided for @coachRadarSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Detecta alumnos en riesgo de abandono antes de perderlos.'**
  String get coachRadarSubtitle;

  /// No description provided for @coachTourLibraryTitle.
  ///
  /// In es, this message translates to:
  /// **'Biblioteca Técnica y Videos'**
  String get coachTourLibraryTitle;

  /// No description provided for @coachTourLibraryDesc.
  ///
  /// In es, this message translates to:
  /// **'Administra tu catálogo de ejercicios, técnicas, grupos musculares y videos demostrativos para tus alumnos.'**
  String get coachTourLibraryDesc;

  /// No description provided for @coachLibraryTag.
  ///
  /// In es, this message translates to:
  /// **'BIBLIOTECA TÉCNICA'**
  String get coachLibraryTag;

  /// No description provided for @coachLibraryTitle.
  ///
  /// In es, this message translates to:
  /// **'Ejercicios y Videos'**
  String get coachLibraryTitle;

  /// No description provided for @coachLibrarySubtitle.
  ///
  /// In es, this message translates to:
  /// **'Gestiona técnica, grupos musculares y videos R2/YouTube'**
  String get coachLibrarySubtitle;

  /// No description provided for @coachTourKpisTitle.
  ///
  /// In es, this message translates to:
  /// **'Métricas Clave del Equipo'**
  String get coachTourKpisTitle;

  /// No description provided for @coachTourKpisDesc.
  ///
  /// In es, this message translates to:
  /// **'Monitorea en tiempo real tus alumnos activos en seguimiento, el promedio de racha de días entrenados y los atletas en riesgo alto.'**
  String get coachTourKpisDesc;

  /// No description provided for @coachKpiStudents.
  ///
  /// In es, this message translates to:
  /// **'ALUMNOS'**
  String get coachKpiStudents;

  /// No description provided for @coachKpiStudentsHint.
  ///
  /// In es, this message translates to:
  /// **'en seguimiento'**
  String get coachKpiStudentsHint;

  /// No description provided for @coachKpiAvgStreak.
  ///
  /// In es, this message translates to:
  /// **'RACHA PROM.'**
  String get coachKpiAvgStreak;

  /// No description provided for @coachKpiAvgStreakHint.
  ///
  /// In es, this message translates to:
  /// **'días por alumno'**
  String get coachKpiAvgStreakHint;

  /// No description provided for @coachKpiHighRisk.
  ///
  /// In es, this message translates to:
  /// **'RIESGO ALTO'**
  String get coachKpiHighRisk;

  /// No description provided for @coachKpiHighRiskHint.
  ///
  /// In es, this message translates to:
  /// **'requieren contacto'**
  String get coachKpiHighRiskHint;

  /// No description provided for @coachTourRadarTitle.
  ///
  /// In es, this message translates to:
  /// **'Radar de Retención y Riesgo'**
  String get coachTourRadarTitle;

  /// No description provided for @coachTourRadarDesc.
  ///
  /// In es, this message translates to:
  /// **'Detecta a tiempo los alumnos que están por perder su racha o llevan días inactivos para motivarlos y retenerlos antes de que abandonen.'**
  String get coachTourRadarDesc;

  /// No description provided for @coachSearchStudentHint.
  ///
  /// In es, this message translates to:
  /// **'Buscar alumno...'**
  String get coachSearchStudentHint;

  /// No description provided for @coachFilterAll.
  ///
  /// In es, this message translates to:
  /// **'Todos'**
  String get coachFilterAll;

  /// No description provided for @coachFilterHigh.
  ///
  /// In es, this message translates to:
  /// **'🔴 Alto Riesgo'**
  String get coachFilterHigh;

  /// No description provided for @coachFilterMedium.
  ///
  /// In es, this message translates to:
  /// **'🟡 Medio Riesgo'**
  String get coachFilterMedium;

  /// No description provided for @coachFilterLow.
  ///
  /// In es, this message translates to:
  /// **'🟢 Normal'**
  String get coachFilterLow;

  /// No description provided for @coachNoSearchResults.
  ///
  /// In es, this message translates to:
  /// **'Sin resultados para esta búsqueda.'**
  String get coachNoSearchResults;

  /// No description provided for @coachRiskHighBadge.
  ///
  /// In es, this message translates to:
  /// **'🔴 Riesgo Alto'**
  String get coachRiskHighBadge;

  /// No description provided for @coachRiskMediumBadge.
  ///
  /// In es, this message translates to:
  /// **'🟡 Riesgo Medio'**
  String get coachRiskMediumBadge;

  /// No description provided for @coachRiskLowBadge.
  ///
  /// In es, this message translates to:
  /// **'🟢 Normal'**
  String get coachRiskLowBadge;

  /// No description provided for @coachStreakDays.
  ///
  /// In es, this message translates to:
  /// **'{streak} días racha'**
  String coachStreakDays(int streak);

  /// No description provided for @coachInactivity.
  ///
  /// In es, this message translates to:
  /// **'Inactividad'**
  String get coachInactivity;

  /// No description provided for @coachContactButton.
  ///
  /// In es, this message translates to:
  /// **'Contactar'**
  String get coachContactButton;

  /// No description provided for @coachInvalidStudentId.
  ///
  /// In es, this message translates to:
  /// **'ID de estudiante no válido'**
  String get coachInvalidStudentId;

  /// No description provided for @coachDefaultCoachName.
  ///
  /// In es, this message translates to:
  /// **'Tu Coach'**
  String get coachDefaultCoachName;

  /// No description provided for @coachMotivationSendError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo enviar el mensaje motivacional. Intenta nuevamente.'**
  String get coachMotivationSendError;

  /// No description provided for @coachMotivationTransmitError.
  ///
  /// In es, this message translates to:
  /// **'Error al transmitir el mensaje: {error}'**
  String coachMotivationTransmitError(String error);

  /// No description provided for @coachMotivationDefaultMessage.
  ///
  /// In es, this message translates to:
  /// **'¡Hola {firstName}! Notamos que hace {days} días que no entrenas. ¿Coordinamos tu próxima sesión? 💪🔥'**
  String coachMotivationDefaultMessage(String firstName, int days);

  /// No description provided for @coachMotivationSentTitle.
  ///
  /// In es, this message translates to:
  /// **'¡Mensaje enviado!'**
  String get coachMotivationSentTitle;

  /// No description provided for @coachMotivationSentSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Notificación enviada al alumno exitosamente.'**
  String get coachMotivationSentSubtitle;

  /// No description provided for @coachMotivationDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'Mensaje de motivación'**
  String get coachMotivationDialogTitle;

  /// No description provided for @coachMotivationDialogSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Enviar a {name} · {lastWorkout}'**
  String coachMotivationDialogSubtitle(String name, String lastWorkout);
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

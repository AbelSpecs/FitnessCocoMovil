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

  /// No description provided for @commonSeeMore.
  ///
  /// In es, this message translates to:
  /// **'Ver más'**
  String get commonSeeMore;

  /// No description provided for @commonSeeLess.
  ///
  /// In es, this message translates to:
  /// **'Ver menos'**
  String get commonSeeLess;

  /// No description provided for @commonDays.
  ///
  /// In es, this message translates to:
  /// **'días'**
  String get commonDays;

  /// No description provided for @commonOptional.
  ///
  /// In es, this message translates to:
  /// **'(opcional)'**
  String get commonOptional;

  /// No description provided for @streakTierSpark.
  ///
  /// In es, this message translates to:
  /// **'Chispa de Esparta'**
  String get streakTierSpark;

  /// No description provided for @streakTierOlympic.
  ///
  /// In es, this message translates to:
  /// **'Llama Olímpica'**
  String get streakTierOlympic;

  /// No description provided for @streakTierHephaestus.
  ///
  /// In es, this message translates to:
  /// **'Forja de Hefesto'**
  String get streakTierHephaestus;

  /// No description provided for @streakTierPhoenix.
  ///
  /// In es, this message translates to:
  /// **'Furia del Fénix'**
  String get streakTierPhoenix;

  /// No description provided for @streakTierTitans.
  ///
  /// In es, this message translates to:
  /// **'Fuego de los Titanes'**
  String get streakTierTitans;

  /// No description provided for @exercisesTitle.
  ///
  /// In es, this message translates to:
  /// **'Ejercicios y Videos'**
  String get exercisesTitle;

  /// No description provided for @exercisesTourTooltip.
  ///
  /// In es, this message translates to:
  /// **'Ver tour de ejercicios'**
  String get exercisesTourTooltip;

  /// No description provided for @exercisesNewTooltip.
  ///
  /// In es, this message translates to:
  /// **'Nuevo ejercicio'**
  String get exercisesNewTooltip;

  /// No description provided for @exercisesTourCreateTitle.
  ///
  /// In es, this message translates to:
  /// **'Crear Ejercicio'**
  String get exercisesTourCreateTitle;

  /// No description provided for @exercisesTourCreateDesc.
  ///
  /// In es, this message translates to:
  /// **'Toca aquí para registrar nuevos ejercicios personalizados con demostración técnica en video.'**
  String get exercisesTourCreateDesc;

  /// No description provided for @exercisesTourKpisTitle.
  ///
  /// In es, this message translates to:
  /// **'Catálogo de Ejercicios'**
  String get exercisesTourKpisTitle;

  /// No description provided for @exercisesTourKpisDesc.
  ///
  /// In es, this message translates to:
  /// **'Consulta cuántos ejercicios tienes registrados en total y cuántos cuentan con video demostrativo.'**
  String get exercisesTourKpisDesc;

  /// No description provided for @exercisesKpiTotal.
  ///
  /// In es, this message translates to:
  /// **'Total'**
  String get exercisesKpiTotal;

  /// No description provided for @exercisesKpiWithVideo.
  ///
  /// In es, this message translates to:
  /// **'Con Video'**
  String get exercisesKpiWithVideo;

  /// No description provided for @exercisesKpiWithoutVideo.
  ///
  /// In es, this message translates to:
  /// **'Sin Video'**
  String get exercisesKpiWithoutVideo;

  /// No description provided for @exercisesTourSearchTitle.
  ///
  /// In es, this message translates to:
  /// **'Buscador Inteligente'**
  String get exercisesTourSearchTitle;

  /// No description provided for @exercisesTourSearchDesc.
  ///
  /// In es, this message translates to:
  /// **'Encuentra cualquier ejercicio al instante buscando por su nombre, técnica o músculo involucrado.'**
  String get exercisesTourSearchDesc;

  /// No description provided for @exercisesSearchHint.
  ///
  /// In es, this message translates to:
  /// **'Buscar ejercicio, técnica o músculo...'**
  String get exercisesSearchHint;

  /// No description provided for @exercisesTourFiltersTitle.
  ///
  /// In es, this message translates to:
  /// **'Filtros por Músculo'**
  String get exercisesTourFiltersTitle;

  /// No description provided for @exercisesTourFiltersDesc.
  ///
  /// In es, this message translates to:
  /// **'Aísla ejercicios por grupo muscular (Pecho, Espalda, Pierna...) o activa el toggle para ver solo los que tienen video.'**
  String get exercisesTourFiltersDesc;

  /// No description provided for @exercisesOnlyVideo.
  ///
  /// In es, this message translates to:
  /// **'Solo con video'**
  String get exercisesOnlyVideo;

  /// No description provided for @exercisesEmptyTitle.
  ///
  /// In es, this message translates to:
  /// **'No se encontraron ejercicios'**
  String get exercisesEmptyTitle;

  /// No description provided for @exercisesEmptySubtitle.
  ///
  /// In es, this message translates to:
  /// **'Prueba cambiando el filtro o registra un nuevo ejercicio técnico.'**
  String get exercisesEmptySubtitle;

  /// No description provided for @exercisesCreateNewButton.
  ///
  /// In es, this message translates to:
  /// **'Crear nuevo ejercicio'**
  String get exercisesCreateNewButton;

  /// No description provided for @exercisesDeleteDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'Eliminar ejercicio'**
  String get exercisesDeleteDialogTitle;

  /// No description provided for @exercisesDeleteDialogMessage.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que deseas eliminar \"{name}\"? Esta acción no se puede deshacer.'**
  String exercisesDeleteDialogMessage(String name);

  /// No description provided for @exercisesDeleteSuccess.
  ///
  /// In es, this message translates to:
  /// **'Ejercicio eliminado correctamente'**
  String get exercisesDeleteSuccess;

  /// No description provided for @exercisesDeleteError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo eliminar el ejercicio (puede estar asignado a una rutina activa)'**
  String get exercisesDeleteError;

  /// No description provided for @exerciseBadgeCustom.
  ///
  /// In es, this message translates to:
  /// **'Personalizado'**
  String get exerciseBadgeCustom;

  /// No description provided for @exerciseBadgeBaseLibrary.
  ///
  /// In es, this message translates to:
  /// **'Biblioteca base'**
  String get exerciseBadgeBaseLibrary;

  /// No description provided for @exerciseNoDescription.
  ///
  /// In es, this message translates to:
  /// **'Sin descripción técnica registrada.'**
  String get exerciseNoDescription;

  /// No description provided for @exerciseWatchVideo.
  ///
  /// In es, this message translates to:
  /// **'Ver video'**
  String get exerciseWatchVideo;

  /// No description provided for @exerciseEditTooltip.
  ///
  /// In es, this message translates to:
  /// **'Editar ejercicio'**
  String get exerciseEditTooltip;

  /// No description provided for @exerciseDeleteTooltip.
  ///
  /// In es, this message translates to:
  /// **'Eliminar ejercicio'**
  String get exerciseDeleteTooltip;

  /// No description provided for @exerciseReadOnly.
  ///
  /// In es, this message translates to:
  /// **'Solo lectura'**
  String get exerciseReadOnly;

  /// No description provided for @exerciseFormPickVideoError.
  ///
  /// In es, this message translates to:
  /// **'Error al seleccionar el video'**
  String get exerciseFormPickVideoError;

  /// No description provided for @exerciseFormAdminOnlyGeneralError.
  ///
  /// In es, this message translates to:
  /// **'Solo un administrador puede editar ejercicios generales.'**
  String get exerciseFormAdminOnlyGeneralError;

  /// No description provided for @exerciseFormUpdatedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Ejercicio actualizado'**
  String get exerciseFormUpdatedSuccess;

  /// No description provided for @exerciseFormCreatedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Ejercicio creado con éxito'**
  String get exerciseFormCreatedSuccess;

  /// No description provided for @exerciseFormSaveServerError.
  ///
  /// In es, this message translates to:
  /// **'Error al guardar el ejercicio en el servidor'**
  String get exerciseFormSaveServerError;

  /// No description provided for @exerciseFormErrorWithDetail.
  ///
  /// In es, this message translates to:
  /// **'Error: {error}'**
  String exerciseFormErrorWithDetail(String error);

  /// No description provided for @exerciseFormEditGeneralTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar Ejercicio General'**
  String get exerciseFormEditGeneralTitle;

  /// No description provided for @exerciseFormEditTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar Ejercicio'**
  String get exerciseFormEditTitle;

  /// No description provided for @exerciseFormNewTitle.
  ///
  /// In es, this message translates to:
  /// **'Nuevo Ejercicio'**
  String get exerciseFormNewTitle;

  /// No description provided for @exerciseFormEditGeneralSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Actualiza los datos y el video demostrativo de este ejercicio general visible para todos los entrenadores.'**
  String get exerciseFormEditGeneralSubtitle;

  /// No description provided for @exerciseFormDefaultSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Registra el ejercicio y añade un video demostrativo para tus alumnos.'**
  String get exerciseFormDefaultSubtitle;

  /// No description provided for @exerciseFormNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre del Ejercicio *'**
  String get exerciseFormNameLabel;

  /// No description provided for @exerciseFormNameRequired.
  ///
  /// In es, this message translates to:
  /// **'El nombre es requerido'**
  String get exerciseFormNameRequired;

  /// No description provided for @exerciseFormMuscleGroupLabel.
  ///
  /// In es, this message translates to:
  /// **'Grupo Muscular'**
  String get exerciseFormMuscleGroupLabel;

  /// No description provided for @exerciseFormDemoVideoLabel.
  ///
  /// In es, this message translates to:
  /// **'Video Demostrativo'**
  String get exerciseFormDemoVideoLabel;

  /// No description provided for @exerciseFormUploadVideoTab.
  ///
  /// In es, this message translates to:
  /// **'Subir Video'**
  String get exerciseFormUploadVideoTab;

  /// No description provided for @exerciseFormKeepCurrentVideo.
  ///
  /// In es, this message translates to:
  /// **'Conservar video actual'**
  String get exerciseFormKeepCurrentVideo;

  /// No description provided for @exerciseFormPickFromGallery.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar video de la galería'**
  String get exerciseFormPickFromGallery;

  /// No description provided for @exerciseFormSupportedFormats.
  ///
  /// In es, this message translates to:
  /// **'Formatos soportados: MP4, MOV, WEBM (hasta 50MB)'**
  String get exerciseFormSupportedFormats;

  /// No description provided for @exerciseFormChangeVideo.
  ///
  /// In es, this message translates to:
  /// **'Cambiar'**
  String get exerciseFormChangeVideo;

  /// No description provided for @exerciseFormChooseVideo.
  ///
  /// In es, this message translates to:
  /// **'Elegir'**
  String get exerciseFormChooseVideo;

  /// No description provided for @exerciseFormUploadingFallback.
  ///
  /// In es, this message translates to:
  /// **'Subiendo a Cloudflare R2...'**
  String get exerciseFormUploadingFallback;

  /// No description provided for @exerciseUploadStatusRequesting.
  ///
  /// In es, this message translates to:
  /// **'Solicitando acceso a Cloudflare R2...'**
  String get exerciseUploadStatusRequesting;

  /// No description provided for @exerciseUploadStatusUploading.
  ///
  /// In es, this message translates to:
  /// **'Subiendo video a Cloudflare R2...'**
  String get exerciseUploadStatusUploading;

  /// No description provided for @exerciseUploadStatusSuccess.
  ///
  /// In es, this message translates to:
  /// **'¡Video subido con éxito!'**
  String get exerciseUploadStatusSuccess;

  /// No description provided for @exerciseUploadStatusError.
  ///
  /// In es, this message translates to:
  /// **'Error al subir video'**
  String get exerciseUploadStatusError;

  /// No description provided for @exerciseFormYoutubeLabel.
  ///
  /// In es, this message translates to:
  /// **'Enlace de YouTube'**
  String get exerciseFormYoutubeLabel;

  /// No description provided for @exerciseFormDescLabel.
  ///
  /// In es, this message translates to:
  /// **'Descripción / Técnica recomendada'**
  String get exerciseFormDescLabel;

  /// No description provided for @exerciseFormDescHint.
  ///
  /// In es, this message translates to:
  /// **'Explica la postura, respiración o consejos...'**
  String get exerciseFormDescHint;

  /// No description provided for @exerciseFormPublishGeneralTitle.
  ///
  /// In es, this message translates to:
  /// **'Publicar como ejercicio general'**
  String get exerciseFormPublishGeneralTitle;

  /// No description provided for @exerciseFormPublishGeneralSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Visible para todos los entrenadores'**
  String get exerciseFormPublishGeneralSubtitle;

  /// No description provided for @exerciseFormSaveChanges.
  ///
  /// In es, this message translates to:
  /// **'Guardar Cambios'**
  String get exerciseFormSaveChanges;

  /// No description provided for @exerciseFormCreateButton.
  ///
  /// In es, this message translates to:
  /// **'Crear Ejercicio'**
  String get exerciseFormCreateButton;

  /// No description provided for @exerciseVideoNoSource.
  ///
  /// In es, this message translates to:
  /// **'No hay enlace ni archivo de video disponible para este ejercicio.'**
  String get exerciseVideoNoSource;

  /// No description provided for @exerciseVideoYoutubeError.
  ///
  /// In es, this message translates to:
  /// **'Error al cargar el reproductor de YouTube: {error}'**
  String exerciseVideoYoutubeError(String error);

  /// No description provided for @exerciseVideoPlaybackError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo reproducir el video. Verifica tu conexión a internet o el formato del archivo.'**
  String get exerciseVideoPlaybackError;

  /// No description provided for @exerciseVideoWatchOnYoutube.
  ///
  /// In es, this message translates to:
  /// **'Ver directamente en YouTube'**
  String get exerciseVideoWatchOnYoutube;

  /// No description provided for @exerciseVideoTechniqueTitle.
  ///
  /// In es, this message translates to:
  /// **'Técnica y ejecución'**
  String get exerciseVideoTechniqueTitle;

  /// No description provided for @exerciseVideoCopyLink.
  ///
  /// In es, this message translates to:
  /// **'Copiar enlace del video'**
  String get exerciseVideoCopyLink;

  /// No description provided for @exerciseVideoLinkCopied.
  ///
  /// In es, this message translates to:
  /// **'Enlace copiado al portapapeles'**
  String get exerciseVideoLinkCopied;

  /// No description provided for @exerciseVideoLoadingPlayer.
  ///
  /// In es, this message translates to:
  /// **'Cargando reproductor de video...'**
  String get exerciseVideoLoadingPlayer;

  /// No description provided for @exerciseVideoOpenYoutube.
  ///
  /// In es, this message translates to:
  /// **'Abrir en YouTube'**
  String get exerciseVideoOpenYoutube;

  /// No description provided for @exerciseVideoUnavailable.
  ///
  /// In es, this message translates to:
  /// **'Video no disponible'**
  String get exerciseVideoUnavailable;

  /// No description provided for @exerciseVideoBadgeNoVideo.
  ///
  /// In es, this message translates to:
  /// **'Sin video'**
  String get exerciseVideoBadgeNoVideo;

  /// No description provided for @exerciseVideoBadgeHd.
  ///
  /// In es, this message translates to:
  /// **'Video HD'**
  String get exerciseVideoBadgeHd;

  /// No description provided for @exerciseVideoSelectorTitle.
  ///
  /// In es, this message translates to:
  /// **'VIDEO DEMOSTRATIVO'**
  String get exerciseVideoSelectorTitle;

  /// No description provided for @exerciseVideoSelectorWebLinkTab.
  ///
  /// In es, this message translates to:
  /// **'Enlace Web'**
  String get exerciseVideoSelectorWebLinkTab;

  /// No description provided for @exerciseVideoSelectorUrlHint.
  ///
  /// In es, this message translates to:
  /// **'https://youtube.com/watch?v=... o enlace .mp4'**
  String get exerciseVideoSelectorUrlHint;

  /// No description provided for @exerciseVideoSelectorYoutubeDetected.
  ///
  /// In es, this message translates to:
  /// **'YouTube Detectado'**
  String get exerciseVideoSelectorYoutubeDetected;

  /// No description provided for @exerciseVideoSelectorDirectCompatible.
  ///
  /// In es, this message translates to:
  /// **'Video directo compatible (.mp4 / .mov / .webm)'**
  String get exerciseVideoSelectorDirectCompatible;

  /// No description provided for @exerciseVideoSelectorTapToSelect.
  ///
  /// In es, this message translates to:
  /// **'Toca para seleccionar video de tu dispositivo'**
  String get exerciseVideoSelectorTapToSelect;

  /// No description provided for @exerciseVideoSelectorSupportedMax.
  ///
  /// In es, this message translates to:
  /// **'Formatos admitidos: MP4, MOV, WEBM (máx. 50MB)'**
  String get exerciseVideoSelectorSupportedMax;

  /// No description provided for @exerciseVideoSelectorReadyR2.
  ///
  /// In es, this message translates to:
  /// **'Listo para subir a Cloudflare R2'**
  String get exerciseVideoSelectorReadyR2;

  /// No description provided for @exerciseVideoSelectorRemoveTooltip.
  ///
  /// In es, this message translates to:
  /// **'Quitar video'**
  String get exerciseVideoSelectorRemoveTooltip;

  /// No description provided for @exerciseVideoSelectorUploadingPct.
  ///
  /// In es, this message translates to:
  /// **'Subiendo video: {percent}%'**
  String exerciseVideoSelectorUploadingPct(String percent);

  /// No description provided for @exerciseVideoSelectorTooLarge.
  ///
  /// In es, this message translates to:
  /// **'El archivo supera los 50MB permitidos. Selecciona uno más liviano o usa YouTube.'**
  String get exerciseVideoSelectorTooLarge;

  /// No description provided for @exerciseVideoSelectorInvalidFormat.
  ///
  /// In es, this message translates to:
  /// **'Formato no admitido (solo .mp4, .mov, .webm).'**
  String get exerciseVideoSelectorInvalidFormat;

  /// No description provided for @exerciseVideoSelectorPickError.
  ///
  /// In es, this message translates to:
  /// **'Error al seleccionar video: {error}'**
  String exerciseVideoSelectorPickError(String error);

  /// No description provided for @quickExerciseTitle.
  ///
  /// In es, this message translates to:
  /// **'Crear ejercicio rápido'**
  String get quickExerciseTitle;

  /// No description provided for @quickExerciseSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Crea un ejercicio nuevo para asignarlo de inmediato a este cliente.'**
  String get quickExerciseSubtitle;

  /// No description provided for @quickExerciseMuscleGroupLabel.
  ///
  /// In es, this message translates to:
  /// **'GRUPO MUSCULAR'**
  String get quickExerciseMuscleGroupLabel;

  /// No description provided for @quickExerciseNameLabel.
  ///
  /// In es, this message translates to:
  /// **'NOMBRE DEL EJERCICIO'**
  String get quickExerciseNameLabel;

  /// No description provided for @quickExerciseNameHint.
  ///
  /// In es, this message translates to:
  /// **'Ej. Press inclinado con mancuernas'**
  String get quickExerciseNameHint;

  /// No description provided for @quickExerciseNameRequired.
  ///
  /// In es, this message translates to:
  /// **'Ingresa un nombre para el ejercicio'**
  String get quickExerciseNameRequired;

  /// No description provided for @quickExerciseDescLabel.
  ///
  /// In es, this message translates to:
  /// **'DESCRIPCIÓN (OPCIONAL)'**
  String get quickExerciseDescLabel;

  /// No description provided for @quickExerciseDescHint.
  ///
  /// In es, this message translates to:
  /// **'Instrucciones o notas del ejercicio'**
  String get quickExerciseDescHint;

  /// No description provided for @quickExerciseSelectMuscleError.
  ///
  /// In es, this message translates to:
  /// **'Selecciona un grupo muscular'**
  String get quickExerciseSelectMuscleError;

  /// No description provided for @quickExerciseCreateError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo crear el ejercicio. Intenta de nuevo.'**
  String get quickExerciseCreateError;

  /// No description provided for @quickExerciseCreateErrorDetail.
  ///
  /// In es, this message translates to:
  /// **'Error al crear ejercicio: {error}'**
  String quickExerciseCreateErrorDetail(String error);

  /// No description provided for @quickExerciseSaveButton.
  ///
  /// In es, this message translates to:
  /// **'Guardar ejercicio'**
  String get quickExerciseSaveButton;

  /// No description provided for @rankingTitle.
  ///
  /// In es, this message translates to:
  /// **'PODIO & RANKING'**
  String get rankingTitle;

  /// No description provided for @rankingTourTooltip.
  ///
  /// In es, this message translates to:
  /// **'Ver tour de ranking'**
  String get rankingTourTooltip;

  /// No description provided for @rankingSubtitleIndependent.
  ///
  /// In es, this message translates to:
  /// **'Escala posiciones en la clasificación global de atletas PyrosFit.'**
  String get rankingSubtitleIndependent;

  /// No description provided for @rankingSubtitleTeam.
  ///
  /// In es, this message translates to:
  /// **'Compite con tu equipo y escala en la clasificación global de PyrosFit.'**
  String get rankingSubtitleTeam;

  /// No description provided for @rankingScopeTeam.
  ///
  /// In es, this message translates to:
  /// **'Tu Coach / Equipo'**
  String get rankingScopeTeam;

  /// No description provided for @rankingScopeGlobal.
  ///
  /// In es, this message translates to:
  /// **'Global PyrosFit'**
  String get rankingScopeGlobal;

  /// No description provided for @rankingCoachLabelTeam.
  ///
  /// In es, this message translates to:
  /// **'Tu Equipo'**
  String get rankingCoachLabelTeam;

  /// No description provided for @rankingCoachLabelGlobal.
  ///
  /// In es, this message translates to:
  /// **'Global'**
  String get rankingCoachLabelGlobal;

  /// No description provided for @rankingTourMetricsTitle.
  ///
  /// In es, this message translates to:
  /// **'Métricas de Competición'**
  String get rankingTourMetricsTitle;

  /// No description provided for @rankingTourMetricsDesc.
  ///
  /// In es, this message translates to:
  /// **'Compara tu rendimiento por Racha de días activos, Puntos o Récord histórico, y ajusta el período de evaluación.'**
  String get rankingTourMetricsDesc;

  /// No description provided for @rankingMetricCurrentStreak.
  ///
  /// In es, this message translates to:
  /// **'Racha actual'**
  String get rankingMetricCurrentStreak;

  /// No description provided for @rankingMetricPoints.
  ///
  /// In es, this message translates to:
  /// **'Puntos'**
  String get rankingMetricPoints;

  /// No description provided for @rankingMetricLongestStreak.
  ///
  /// In es, this message translates to:
  /// **'Récord histórico'**
  String get rankingMetricLongestStreak;

  /// No description provided for @rankingPeriodWeek.
  ///
  /// In es, this message translates to:
  /// **'Semana'**
  String get rankingPeriodWeek;

  /// No description provided for @rankingPeriodMonth.
  ///
  /// In es, this message translates to:
  /// **'Mes'**
  String get rankingPeriodMonth;

  /// No description provided for @rankingPeriodSeason.
  ///
  /// In es, this message translates to:
  /// **'Temporada'**
  String get rankingPeriodSeason;

  /// No description provided for @rankingTourPodiumTitle.
  ///
  /// In es, this message translates to:
  /// **'Podio de Atletas'**
  String get rankingTourPodiumTitle;

  /// No description provided for @rankingTourPodiumDesc.
  ///
  /// In es, this message translates to:
  /// **'Los 3 atletas más constantes lideran el podio con insignias y coronas de honor.'**
  String get rankingTourPodiumDesc;

  /// No description provided for @rankingTourMyPositionTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu Posición Actual'**
  String get rankingTourMyPositionTitle;

  /// No description provided for @rankingTourMyPositionDesc.
  ///
  /// In es, this message translates to:
  /// **'Aquí ves tu posición exacta en la tabla, tus puntos y la diferencia para escalar al siguiente puesto.'**
  String get rankingTourMyPositionDesc;

  /// No description provided for @rankingEmptySearch.
  ///
  /// In es, this message translates to:
  /// **'No se encontraron alumnos en esta clasificación.'**
  String get rankingEmptySearch;

  /// No description provided for @rankingPodiumHeader.
  ///
  /// In es, this message translates to:
  /// **'PODIO · {period}'**
  String rankingPodiumHeader(String period);

  /// No description provided for @rankingYourRank.
  ///
  /// In es, this message translates to:
  /// **'TU PUESTO'**
  String get rankingYourRank;

  /// No description provided for @rankingGapToReach.
  ///
  /// In es, this message translates to:
  /// **'{value} {unit} para alcanzar a {name}'**
  String rankingGapToReach(String value, String unit, String name);

  /// No description provided for @rankingOnTop.
  ///
  /// In es, this message translates to:
  /// **'¡Estás en la cima! Defiende tu puesto.'**
  String get rankingOnTop;

  /// No description provided for @rankingYouBadge.
  ///
  /// In es, this message translates to:
  /// **'TÚ'**
  String get rankingYouBadge;

  /// No description provided for @rankingDefaultStudentName.
  ///
  /// In es, this message translates to:
  /// **'Alumno #{id}'**
  String rankingDefaultStudentName(int id);

  /// No description provided for @commonGenericRetryError.
  ///
  /// In es, this message translates to:
  /// **'Ocurrió un error, por favor intenta de nuevo.'**
  String get commonGenericRetryError;

  /// No description provided for @commonTodayUpper.
  ///
  /// In es, this message translates to:
  /// **'HOY'**
  String get commonTodayUpper;

  /// No description provided for @commonDone.
  ///
  /// In es, this message translates to:
  /// **'Hecho'**
  String get commonDone;

  /// No description provided for @commonCompleted.
  ///
  /// In es, this message translates to:
  /// **'Completado'**
  String get commonCompleted;

  /// No description provided for @commonCopy.
  ///
  /// In es, this message translates to:
  /// **'Copiar'**
  String get commonCopy;

  /// No description provided for @commonDuplicate.
  ///
  /// In es, this message translates to:
  /// **'Duplicar'**
  String get commonDuplicate;

  /// No description provided for @commonPlay.
  ///
  /// In es, this message translates to:
  /// **'Reproducir'**
  String get commonPlay;

  /// No description provided for @restTimerReady.
  ///
  /// In es, this message translates to:
  /// **'¡LISTO!'**
  String get restTimerReady;

  /// No description provided for @restTimerPaused.
  ///
  /// In es, this message translates to:
  /// **'PAUSADO'**
  String get restTimerPaused;

  /// No description provided for @restTimerRest.
  ///
  /// In es, this message translates to:
  /// **'DESCANSO'**
  String get restTimerRest;

  /// No description provided for @restInputDefaultLabel.
  ///
  /// In es, this message translates to:
  /// **'Descanso'**
  String get restInputDefaultLabel;

  /// No description provided for @restInputFixedLabel.
  ///
  /// In es, this message translates to:
  /// **'Descanso (Fijo)'**
  String get restInputFixedLabel;

  /// No description provided for @restInputPresetsTitle.
  ///
  /// In es, this message translates to:
  /// **'Tiempos de descanso sugeridos'**
  String get restInputPresetsTitle;

  /// No description provided for @restInputHint.
  ///
  /// In es, this message translates to:
  /// **'Ej. 90s, 1:30'**
  String get restInputHint;

  /// No description provided for @restInputPresetsTooltip.
  ///
  /// In es, this message translates to:
  /// **'Sugerencias de descanso'**
  String get restInputPresetsTooltip;

  /// No description provided for @inputEquivalentTo.
  ///
  /// In es, this message translates to:
  /// **'Equivale a: {value}'**
  String inputEquivalentTo(String value);

  /// No description provided for @weightInputDefaultLabel.
  ///
  /// In es, this message translates to:
  /// **'Peso'**
  String get weightInputDefaultLabel;

  /// No description provided for @weightInputPresetsTitle.
  ///
  /// In es, this message translates to:
  /// **'Pesos comunes sugeridos'**
  String get weightInputPresetsTitle;

  /// No description provided for @weightInputPresetsTooltip.
  ///
  /// In es, this message translates to:
  /// **'Pesos sugeridos'**
  String get weightInputPresetsTooltip;

  /// No description provided for @weightInputHintLbs.
  ///
  /// In es, this message translates to:
  /// **'Ej. 45'**
  String get weightInputHintLbs;

  /// No description provided for @weightInputHintKg.
  ///
  /// In es, this message translates to:
  /// **'Ej. 20'**
  String get weightInputHintKg;

  /// No description provided for @weeklyRoutineTourNavTitle.
  ///
  /// In es, this message translates to:
  /// **'Navegación Semanal'**
  String get weeklyRoutineTourNavTitle;

  /// No description provided for @weeklyRoutineTourNavDesc.
  ///
  /// In es, this message translates to:
  /// **'Usa las flechas para explorar tus rutinas de semanas anteriores o consultar la planificación de las próximas semanas.'**
  String get weeklyRoutineTourNavDesc;

  /// No description provided for @weeklyRoutineThisWeek.
  ///
  /// In es, this message translates to:
  /// **'Esta Semana'**
  String get weeklyRoutineThisWeek;

  /// No description provided for @weeklyRoutineWeekOf.
  ///
  /// In es, this message translates to:
  /// **'Semana del {date}'**
  String weeklyRoutineWeekOf(String date);

  /// No description provided for @weeklyRoutineTourTooltip.
  ///
  /// In es, this message translates to:
  /// **'Ver tour de rutina semanal'**
  String get weeklyRoutineTourTooltip;

  /// No description provided for @weeklyRoutineTourProgramTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu Plan de Entrenamiento'**
  String get weeklyRoutineTourProgramTitle;

  /// No description provided for @weeklyRoutineTourProgramDesc.
  ///
  /// In es, this message translates to:
  /// **'Aquí se organiza tu rutina dividida por días. Puedes tocar cualquier día para registrar tus ejercicios.'**
  String get weeklyRoutineTourProgramDesc;

  /// No description provided for @weeklyRoutineProgramTag.
  ///
  /// In es, this message translates to:
  /// **'TU PROGRAMA'**
  String get weeklyRoutineProgramTag;

  /// No description provided for @weeklyRoutineTitle.
  ///
  /// In es, this message translates to:
  /// **'Rutina semanal'**
  String get weeklyRoutineTitle;

  /// No description provided for @weeklyRoutineSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Pulsa cualquier día para ver los ejercicios, registrar tu sesión y consultar el historial.'**
  String get weeklyRoutineSubtitle;

  /// No description provided for @weeklyRoutineTourGridTitle.
  ///
  /// In es, this message translates to:
  /// **'Días de Rutina y Músculos'**
  String get weeklyRoutineTourGridTitle;

  /// No description provided for @weeklyRoutineTourGridDesc.
  ///
  /// In es, this message translates to:
  /// **'Cada tarjeta indica el grupo muscular trabajado (ej. Pecho, Pierna o Descanso) y el check verde cuando completas la sesión.'**
  String get weeklyRoutineTourGridDesc;

  /// No description provided for @weeklyRoutineExercisesShort.
  ///
  /// In es, this message translates to:
  /// **'{count} ej.'**
  String weeklyRoutineExercisesShort(int count);

  /// No description provided for @dailyRoutineBackToWeek.
  ///
  /// In es, this message translates to:
  /// **'Volver a la semana'**
  String get dailyRoutineBackToWeek;

  /// No description provided for @dailyRoutineRestFinished.
  ///
  /// In es, this message translates to:
  /// **'¡Descanso completado! Listo para continuar con tu siguiente serie 🔥'**
  String get dailyRoutineRestFinished;

  /// No description provided for @dailyRoutineExercisesCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 ejercicio} other{{count} ejercicios}}'**
  String dailyRoutineExercisesCount(int count);

  /// No description provided for @dailyRoutineAddExercise.
  ///
  /// In es, this message translates to:
  /// **'Agregar ejercicio'**
  String get dailyRoutineAddExercise;

  /// No description provided for @dailyRoutineAddExerciseToday.
  ///
  /// In es, this message translates to:
  /// **'Agregar ejercicio a este día'**
  String get dailyRoutineAddExerciseToday;

  /// No description provided for @dailyRoutineRestMessage.
  ///
  /// In es, this message translates to:
  /// **'Recuperarse es parte del entrenamiento. Hidrátate, duerme bien y mueve el cuerpo con calma.'**
  String get dailyRoutineRestMessage;

  /// No description provided for @dailyRoutineSupersetHeader.
  ///
  /// In es, this message translates to:
  /// **'SERIE COMBINADA #{tag}'**
  String dailyRoutineSupersetHeader(String tag);

  /// No description provided for @dailyRoutineSupersetSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Realiza 1 set de cada ejercicio antes de descansar'**
  String get dailyRoutineSupersetSubtitle;

  /// No description provided for @dailyRoutineSupersetSingleRest.
  ///
  /// In es, this message translates to:
  /// **'Descanso único al final'**
  String get dailyRoutineSupersetSingleRest;

  /// No description provided for @dailyRoutineAllCompleted.
  ///
  /// In es, this message translates to:
  /// **'¡Rutina completada! Has completado todos los ejercicios del día. Racha y progreso actualizados 🔥'**
  String get dailyRoutineAllCompleted;

  /// No description provided for @dailyRoutineExerciseCompleted.
  ///
  /// In es, this message translates to:
  /// **'¡Ejercicio completado! Progreso guardado 💪'**
  String get dailyRoutineExerciseCompleted;

  /// No description provided for @dailyRoutineExerciseCompleteError.
  ///
  /// In es, this message translates to:
  /// **'Error al terminar ejercicio'**
  String get dailyRoutineExerciseCompleteError;

  /// No description provided for @dailyRoutineSupersetBadge.
  ///
  /// In es, this message translates to:
  /// **'Serie Combinada #{tag} • Ejercicio {order} de {total}'**
  String dailyRoutineSupersetBadge(String tag, int order, int total);

  /// No description provided for @dailyRoutineSupersetFirst.
  ///
  /// In es, this message translates to:
  /// **'1° en la combinación'**
  String get dailyRoutineSupersetFirst;

  /// No description provided for @dailyRoutineSupersetLast.
  ///
  /// In es, this message translates to:
  /// **'Cierre de ronda (Activa descanso)'**
  String get dailyRoutineSupersetLast;

  /// No description provided for @dailyRoutineSetsCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 serie} other{{count} series}}'**
  String dailyRoutineSetsCount(int count);

  /// No description provided for @dailyRoutineWatchTechnique.
  ///
  /// In es, this message translates to:
  /// **'Ver técnica de {name}'**
  String dailyRoutineWatchTechnique(String name);

  /// No description provided for @dailyRoutineLockPrevSet.
  ///
  /// In es, this message translates to:
  /// **'Completa tu serie anterior en este ejercicio'**
  String get dailyRoutineLockPrevSet;

  /// No description provided for @dailyRoutineLockPriorExercise.
  ///
  /// In es, this message translates to:
  /// **'Completa primero el Set #{setNumber} de {exerciseName}'**
  String dailyRoutineLockPriorExercise(int setNumber, String exerciseName);

  /// No description provided for @dailyRoutineLockPrevRound.
  ///
  /// In es, this message translates to:
  /// **'Completa la ronda anterior en {exerciseName} antes de iniciar el Set #{setNumber}'**
  String dailyRoutineLockPrevRound(String exerciseName, int setNumber);

  /// No description provided for @dailyRoutineLockStandard.
  ///
  /// In es, this message translates to:
  /// **'Completa la serie anterior antes de continuar'**
  String get dailyRoutineLockStandard;

  /// No description provided for @dailyRoutineTimerCombinedLabel.
  ///
  /// In es, this message translates to:
  /// **'Descanso Combinado • Ronda #{round}'**
  String dailyRoutineTimerCombinedLabel(String round);

  /// No description provided for @dailyRoutineTimerSetLabel.
  ///
  /// In es, this message translates to:
  /// **'{name} • Serie #{setNumber}'**
  String dailyRoutineTimerSetLabel(String name, String setNumber);

  /// No description provided for @dailyRoutineSupersetNextNamed.
  ///
  /// In es, this message translates to:
  /// **'¡Set completado! Pasa directo a {name} ({orderLabel}) sin descanso ⚡'**
  String dailyRoutineSupersetNextNamed(String name, String orderLabel);

  /// No description provided for @dailyRoutineSupersetExerciseOrder.
  ///
  /// In es, this message translates to:
  /// **'Ejercicio #{order}'**
  String dailyRoutineSupersetExerciseOrder(int order);

  /// No description provided for @dailyRoutineSupersetNextWord.
  ///
  /// In es, this message translates to:
  /// **'siguiente'**
  String get dailyRoutineSupersetNextWord;

  /// No description provided for @dailyRoutineSupersetNextGeneric.
  ///
  /// In es, this message translates to:
  /// **'¡Set completado! Pasa directo al siguiente ejercicio de la combinación ⚡'**
  String get dailyRoutineSupersetNextGeneric;

  /// No description provided for @dailyRoutineSupersetRoundDone.
  ///
  /// In es, this message translates to:
  /// **'¡Ronda combinada completada! Iniciando descanso de {seconds}s 🔥'**
  String dailyRoutineSupersetRoundDone(int seconds);

  /// No description provided for @dailyRoutineSetUpdateError.
  ///
  /// In es, this message translates to:
  /// **'Error al actualizar la serie'**
  String get dailyRoutineSetUpdateError;

  /// No description provided for @dailyRoutineNotesHeader.
  ///
  /// In es, this message translates to:
  /// **'NOTAS (Opcional)'**
  String get dailyRoutineNotesHeader;

  /// No description provided for @dailyRoutineNotesHint.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo se sintió el peso?'**
  String get dailyRoutineNotesHint;

  /// No description provided for @dailyRoutineRestInProgress.
  ///
  /// In es, this message translates to:
  /// **'Descanso en curso...'**
  String get dailyRoutineRestInProgress;

  /// No description provided for @dailyRoutineFinishExercise.
  ///
  /// In es, this message translates to:
  /// **'Terminar Ejercicio'**
  String get dailyRoutineFinishExercise;

  /// No description provided for @dailyRoutineSetNumber.
  ///
  /// In es, this message translates to:
  /// **'Serie #{number}'**
  String dailyRoutineSetNumber(int number);

  /// No description provided for @dailyRoutineSetLockedTooltip.
  ///
  /// In es, this message translates to:
  /// **'Bloqueada hasta completar la serie anterior'**
  String get dailyRoutineSetLockedTooltip;

  /// No description provided for @dailyRoutineSetDirect.
  ///
  /// In es, this message translates to:
  /// **'Directo'**
  String get dailyRoutineSetDirect;

  /// No description provided for @dailyRoutineSetSingleRest.
  ///
  /// In es, this message translates to:
  /// **'Único: {seconds}s'**
  String dailyRoutineSetSingleRest(int seconds);

  /// No description provided for @dailyRoutineSetTarget.
  ///
  /// In es, this message translates to:
  /// **'Objetivo:'**
  String get dailyRoutineSetTarget;

  /// No description provided for @dailyRoutineSetRepsAchieved.
  ///
  /// In es, this message translates to:
  /// **'Reps logradas'**
  String get dailyRoutineSetRepsAchieved;

  /// No description provided for @dailyRoutineSetWeightAchieved.
  ///
  /// In es, this message translates to:
  /// **'Peso logrado (kg)'**
  String get dailyRoutineSetWeightAchieved;

  /// No description provided for @dailyRoutineSetMustCompletePrev.
  ///
  /// In es, this message translates to:
  /// **'Debes completar la serie anterior antes de continuar'**
  String get dailyRoutineSetMustCompletePrev;

  /// No description provided for @dailyRoutineSetRestRunningToast.
  ///
  /// In es, this message translates to:
  /// **'Descanso en curso. Espera a que el cronómetro termine o ciérralo.'**
  String get dailyRoutineSetRestRunningToast;

  /// No description provided for @routineDraftCleared.
  ///
  /// In es, this message translates to:
  /// **'Borrador limpiado: Se han restablecido los campos del ejercicio'**
  String get routineDraftCleared;

  /// No description provided for @routineSetCopiedToast.
  ///
  /// In es, this message translates to:
  /// **'Serie copiada: {reps} reps • {weight}'**
  String routineSetCopiedToast(String reps, String weight);

  /// No description provided for @routineSetDuplicatedToast.
  ///
  /// In es, this message translates to:
  /// **'Serie duplicada: Se añadió una copia arriba'**
  String get routineSetDuplicatedToast;

  /// No description provided for @routineSetPastedToast.
  ///
  /// In es, this message translates to:
  /// **'Serie pegada: Se añadió la serie copiada arriba'**
  String get routineSetPastedToast;

  /// No description provided for @routineSelectExerciseError.
  ///
  /// In es, this message translates to:
  /// **'Selecciona un ejercicio para agregar'**
  String get routineSelectExerciseError;

  /// No description provided for @routineAddExerciseError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo agregar el ejercicio a la rutina.'**
  String get routineAddExerciseError;

  /// No description provided for @routineAddExerciseTitle.
  ///
  /// In es, this message translates to:
  /// **'AGREGAR EJERCICIO'**
  String get routineAddExerciseTitle;

  /// No description provided for @routineExerciseLabel.
  ///
  /// In es, this message translates to:
  /// **'EJERCICIO'**
  String get routineExerciseLabel;

  /// No description provided for @routineSelectExerciseHint.
  ///
  /// In es, this message translates to:
  /// **'Selecciona un ejercicio'**
  String get routineSelectExerciseHint;

  /// No description provided for @routineCreateExerciseLink.
  ///
  /// In es, this message translates to:
  /// **'¿No encuentras el ejercicio? Crear nuevo'**
  String get routineCreateExerciseLink;

  /// No description provided for @routineSupersetQuestion.
  ///
  /// In es, this message translates to:
  /// **'¿Es una Serie Combinada (Superserie)?'**
  String get routineSupersetQuestion;

  /// No description provided for @routineSupersetDesc.
  ///
  /// In es, this message translates to:
  /// **'Ejecuta este ejercicio junto a otros en la misma ronda sin descanso intermedio.'**
  String get routineSupersetDesc;

  /// No description provided for @routineSupersetSelectBlock.
  ///
  /// In es, this message translates to:
  /// **'SELECCIONA EL BLOQUE COMBINADO'**
  String get routineSupersetSelectBlock;

  /// No description provided for @routineSupersetChip.
  ///
  /// In es, this message translates to:
  /// **'Serie #{tag} ({count} ejerc.)'**
  String routineSupersetChip(String tag, int count);

  /// No description provided for @routineSupersetNewChip.
  ///
  /// In es, this message translates to:
  /// **'+ Nueva Serie (#{tag})'**
  String routineSupersetNewChip(String tag);

  /// No description provided for @routineSupersetOrderBadge.
  ///
  /// In es, this message translates to:
  /// **'#{tag} • Ejercicio #{order}'**
  String routineSupersetOrderBadge(String tag, int order);

  /// No description provided for @routineSupersetLinkedTitle.
  ///
  /// In es, this message translates to:
  /// **'Vinculado a Serie #{tag} existente'**
  String routineSupersetLinkedTitle(String tag);

  /// No description provided for @routineSupersetLinkedDesc.
  ///
  /// In es, this message translates to:
  /// **'Descanso sincronizado con el 1er ejercicio ({name}): {rest}s'**
  String routineSupersetLinkedDesc(String name, String rest);

  /// No description provided for @routineSupersetFirstExFallback.
  ///
  /// In es, this message translates to:
  /// **'Ejercicio #1'**
  String get routineSupersetFirstExFallback;

  /// No description provided for @routineSupersetSingleRestTitle.
  ///
  /// In es, this message translates to:
  /// **'Descanso Único para Serie #{tag}'**
  String routineSupersetSingleRestTitle(String tag);

  /// No description provided for @routineSupersetCombinedRestLabel.
  ///
  /// In es, this message translates to:
  /// **'Descanso único de la ronda combinada'**
  String get routineSupersetCombinedRestLabel;

  /// No description provided for @routineSetsHeader.
  ///
  /// In es, this message translates to:
  /// **'SERIES ({count})'**
  String routineSetsHeader(int count);

  /// No description provided for @routineAddSetTop.
  ///
  /// In es, this message translates to:
  /// **'Agregar serie (arriba)'**
  String get routineAddSetTop;

  /// No description provided for @routinePasteSetButton.
  ///
  /// In es, this message translates to:
  /// **'Pegar serie ({reps} reps • {weight})'**
  String routinePasteSetButton(String reps, String weight);

  /// No description provided for @routineDeleteSetTooltip.
  ///
  /// In es, this message translates to:
  /// **'Eliminar serie'**
  String get routineDeleteSetTooltip;

  /// No description provided for @routineNotesInstructionsLabel.
  ///
  /// In es, this message translates to:
  /// **'Notas / Instrucciones (opcional)'**
  String get routineNotesInstructionsLabel;

  /// No description provided for @routineNotesInstructionsHint.
  ///
  /// In es, this message translates to:
  /// **'Ej. Controlar la bajada en 3 segundos'**
  String get routineNotesInstructionsHint;

  /// No description provided for @routineClearFields.
  ///
  /// In es, this message translates to:
  /// **'Limpiar campos'**
  String get routineClearFields;

  /// No description provided for @routineSavingExercise.
  ///
  /// In es, this message translates to:
  /// **'Guardando ejercicio...'**
  String get routineSavingExercise;

  /// No description provided for @routineAddExerciseSubmit.
  ///
  /// In es, this message translates to:
  /// **'Agregar Ejercicio a Rutina'**
  String get routineAddExerciseSubmit;

  /// No description provided for @clinicalNotRecorded.
  ///
  /// In es, this message translates to:
  /// **'No registrado'**
  String get clinicalNotRecorded;

  /// No description provided for @clinicalNotRecordedFem.
  ///
  /// In es, this message translates to:
  /// **'No registrada'**
  String get clinicalNotRecordedFem;

  /// No description provided for @clinicalNotSpecified.
  ///
  /// In es, this message translates to:
  /// **'No especificado'**
  String get clinicalNotSpecified;

  /// No description provided for @clinicalNotSpecifiedFem.
  ///
  /// In es, this message translates to:
  /// **'No especificada'**
  String get clinicalNotSpecifiedFem;

  /// No description provided for @clinicalAgeYears.
  ///
  /// In es, this message translates to:
  /// **'{age} años'**
  String clinicalAgeYears(int age);

  /// No description provided for @bmiUnderweight.
  ///
  /// In es, this message translates to:
  /// **'Bajo peso'**
  String get bmiUnderweight;

  /// No description provided for @bmiNormal.
  ///
  /// In es, this message translates to:
  /// **'Normal'**
  String get bmiNormal;

  /// No description provided for @bmiOverweight.
  ///
  /// In es, this message translates to:
  /// **'Sobrepeso'**
  String get bmiOverweight;

  /// No description provided for @bmiObesity.
  ///
  /// In es, this message translates to:
  /// **'Obesidad'**
  String get bmiObesity;

  /// No description provided for @activitySedentary.
  ///
  /// In es, this message translates to:
  /// **'Sedentario (Poco o ningún ejercicio)'**
  String get activitySedentary;

  /// No description provided for @activityLight.
  ///
  /// In es, this message translates to:
  /// **'Ligero (1-3 días/semana)'**
  String get activityLight;

  /// No description provided for @activityModerate.
  ///
  /// In es, this message translates to:
  /// **'Moderado (3-5 días/semana)'**
  String get activityModerate;

  /// No description provided for @activityVeryActive.
  ///
  /// In es, this message translates to:
  /// **'Muy Activo (6-7 días/semana)'**
  String get activityVeryActive;

  /// No description provided for @activityExtraActive.
  ///
  /// In es, this message translates to:
  /// **'Atleta / Intenso (Doble sesión)'**
  String get activityExtraActive;

  /// No description provided for @expWithExperience.
  ///
  /// In es, this message translates to:
  /// **'Con experiencia previa'**
  String get expWithExperience;

  /// No description provided for @expBeginner.
  ///
  /// In es, this message translates to:
  /// **'Principiante'**
  String get expBeginner;

  /// No description provided for @expBeginnerDetail.
  ///
  /// In es, this message translates to:
  /// **'Principiante (< 6 meses)'**
  String get expBeginnerDetail;

  /// No description provided for @expNoviceDetail.
  ///
  /// In es, this message translates to:
  /// **'Novato (6m - 1 año)'**
  String get expNoviceDetail;

  /// No description provided for @expIntermediateDetail.
  ///
  /// In es, this message translates to:
  /// **'Intermedio (1 - 3 años)'**
  String get expIntermediateDetail;

  /// No description provided for @expAdvancedDetail.
  ///
  /// In es, this message translates to:
  /// **'Avanzado (> 3 años)'**
  String get expAdvancedDetail;

  /// No description provided for @clinicalLoading.
  ///
  /// In es, this message translates to:
  /// **'Cargando ficha clínica y antropométrica…'**
  String get clinicalLoading;

  /// No description provided for @clinicalCardTitle.
  ///
  /// In es, this message translates to:
  /// **'FICHA CLÍNICA & ANTROPOMETRÍA'**
  String get clinicalCardTitle;

  /// No description provided for @clinicalHealthAlert.
  ///
  /// In es, this message translates to:
  /// **'ALERTA DE SALUD'**
  String get clinicalHealthAlert;

  /// No description provided for @clinicalQuickStats.
  ///
  /// In es, this message translates to:
  /// **'{weight} · {height} · IMC {bmi} ({category})'**
  String clinicalQuickStats(
      String weight, String height, String bmi, String category);

  /// No description provided for @clinicalMetricsTitle.
  ///
  /// In es, this message translates to:
  /// **'MÉTRICAS ANTROPOMÉTRICAS'**
  String get clinicalMetricsTitle;

  /// No description provided for @clinicalMetricWeight.
  ///
  /// In es, this message translates to:
  /// **'PESO'**
  String get clinicalMetricWeight;

  /// No description provided for @clinicalMetricHeight.
  ///
  /// In es, this message translates to:
  /// **'ALTURA'**
  String get clinicalMetricHeight;

  /// No description provided for @clinicalMetricBodyFat.
  ///
  /// In es, this message translates to:
  /// **'% GRASA'**
  String get clinicalMetricBodyFat;

  /// No description provided for @clinicalMetricBmiWho.
  ///
  /// In es, this message translates to:
  /// **'IMC (OMS)'**
  String get clinicalMetricBmiWho;

  /// No description provided for @clinicalMetricLeanMass.
  ///
  /// In es, this message translates to:
  /// **'MASA MAGRA'**
  String get clinicalMetricLeanMass;

  /// No description provided for @clinicalMetricFatMass.
  ///
  /// In es, this message translates to:
  /// **'MASA GRASA'**
  String get clinicalMetricFatMass;

  /// No description provided for @clinicalMetricBmr.
  ///
  /// In es, this message translates to:
  /// **'METABOLISMO BASAL'**
  String get clinicalMetricBmr;

  /// No description provided for @clinicalMetricTdee.
  ///
  /// In es, this message translates to:
  /// **'GASTO DIARIO (TDEE)'**
  String get clinicalMetricTdee;

  /// No description provided for @clinicalSportsProfileTitle.
  ///
  /// In es, this message translates to:
  /// **'PERFIL DEPORTIVO'**
  String get clinicalSportsProfileTitle;

  /// No description provided for @clinicalMainGoal.
  ///
  /// In es, this message translates to:
  /// **'Objetivo Principal:'**
  String get clinicalMainGoal;

  /// No description provided for @clinicalActivityLevel.
  ///
  /// In es, this message translates to:
  /// **'Nivel de Actividad:'**
  String get clinicalActivityLevel;

  /// No description provided for @clinicalFitnessExperience.
  ///
  /// In es, this message translates to:
  /// **'Experiencia Fitness:'**
  String get clinicalFitnessExperience;

  /// No description provided for @clinicalMedicalSectionTitle.
  ///
  /// In es, this message translates to:
  /// **'CONDICIONES MÉDICAS & SEGURIDAD'**
  String get clinicalMedicalSectionTitle;

  /// No description provided for @clinicalDiagnosedCondition.
  ///
  /// In es, this message translates to:
  /// **'Condición Médica Diagnosticada:'**
  String get clinicalDiagnosedCondition;

  /// No description provided for @clinicalRegisteredAllergies.
  ///
  /// In es, this message translates to:
  /// **'Alergias Registradas:'**
  String get clinicalRegisteredAllergies;

  /// No description provided for @clinicalStudentNotes.
  ///
  /// In es, this message translates to:
  /// **'Notas Generales del Alumno:'**
  String get clinicalStudentNotes;

  /// No description provided for @clientsLoadError.
  ///
  /// In es, this message translates to:
  /// **'Ocurrió un error al cargar la lista de clientes.'**
  String get clientsLoadError;

  /// No description provided for @clientsCreateExerciseError.
  ///
  /// In es, this message translates to:
  /// **'Ocurrió un error al crear el ejercicio.'**
  String get clientsCreateExerciseError;

  /// No description provided for @clientsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Busca un cliente y entra a su rutina para revisarla o ajustarla.'**
  String get clientsSubtitle;

  /// No description provided for @clientsTourSearchTitle.
  ///
  /// In es, this message translates to:
  /// **'Buscador de Alumnos'**
  String get clientsTourSearchTitle;

  /// No description provided for @clientsTourSearchDesc.
  ///
  /// In es, this message translates to:
  /// **'Filtra rápidamente a tus alumnos por nombre, condición física u objetivo para consultar sus fichas.'**
  String get clientsTourSearchDesc;

  /// No description provided for @clientsSearchHint.
  ///
  /// In es, this message translates to:
  /// **'Buscar por nombre u objetivo...'**
  String get clientsSearchHint;

  /// No description provided for @clientsEmpty.
  ///
  /// In es, this message translates to:
  /// **'No se encontraron clientes.'**
  String get clientsEmpty;

  /// No description provided for @clientsTourListTitle.
  ///
  /// In es, this message translates to:
  /// **'Gestión y Agendas'**
  String get clientsTourListTitle;

  /// No description provided for @clientsTourListDesc.
  ///
  /// In es, this message translates to:
  /// **'Selecciona a un alumno para acceder a su agenda diaria de ejercicios, historial clínico y personalización de rutinas.'**
  String get clientsTourListDesc;

  /// No description provided for @clientsGoalUndefined.
  ///
  /// In es, this message translates to:
  /// **'OBJETIVO NO DEFINIDO'**
  String get clientsGoalUndefined;

  /// No description provided for @clientRoutinesTitle.
  ///
  /// In es, this message translates to:
  /// **'Agenda del Cliente'**
  String get clientRoutinesTitle;

  /// No description provided for @clientRoutinesTourHeaderTitle.
  ///
  /// In es, this message translates to:
  /// **'Ficha del Alumno'**
  String get clientRoutinesTourHeaderTitle;

  /// No description provided for @clientRoutinesTourHeaderDesc.
  ///
  /// In es, this message translates to:
  /// **'Consulta los datos del alumno y accede a sus ajustes de métricas corporales y objetivos.'**
  String get clientRoutinesTourHeaderDesc;

  /// No description provided for @clientRoutinesStudentTag.
  ///
  /// In es, this message translates to:
  /// **'ALUMNO'**
  String get clientRoutinesStudentTag;

  /// No description provided for @clientRoutinesAdjustTooltip.
  ///
  /// In es, this message translates to:
  /// **'Ajustar cliente y métricas del alumno'**
  String get clientRoutinesAdjustTooltip;

  /// No description provided for @clientRoutinesTourClinicalTitle.
  ///
  /// In es, this message translates to:
  /// **'Historial Clínico'**
  String get clientRoutinesTourClinicalTitle;

  /// No description provided for @clientRoutinesTourClinicalDesc.
  ///
  /// In es, this message translates to:
  /// **'Revisa patologías, lesiones y alertas de salud antes de prescribir cargas de trabajo.'**
  String get clientRoutinesTourClinicalDesc;

  /// No description provided for @clientRoutinesTourControlsTitle.
  ///
  /// In es, this message translates to:
  /// **'Planificación y Calendario'**
  String get clientRoutinesTourControlsTitle;

  /// No description provided for @clientRoutinesTourControlsDesc.
  ///
  /// In es, this message translates to:
  /// **'Selecciona la fecha en el calendario y crea nuevas rutinas personalizadas para este alumno.'**
  String get clientRoutinesTourControlsDesc;

  /// No description provided for @clientRoutinesNewButton.
  ///
  /// In es, this message translates to:
  /// **'Nueva Rutina'**
  String get clientRoutinesNewButton;

  /// No description provided for @clientRoutinesTourListTitle.
  ///
  /// In es, this message translates to:
  /// **'Ejercicios Programados'**
  String get clientRoutinesTourListTitle;

  /// No description provided for @clientRoutinesTourListDesc.
  ///
  /// In es, this message translates to:
  /// **'Visualiza la lista de ejercicios asignados para el día. Podrás editar repeticiones, series o eliminarlos si cambias el plan.'**
  String get clientRoutinesTourListDesc;

  /// No description provided for @clientRoutinesEmptyTitle.
  ///
  /// In es, this message translates to:
  /// **'Sin rutinas programadas'**
  String get clientRoutinesEmptyTitle;

  /// No description provided for @clientRoutinesEmptySubtitle.
  ///
  /// In es, this message translates to:
  /// **'No hay ejercicios para el día seleccionado.'**
  String get clientRoutinesEmptySubtitle;

  /// No description provided for @clientRoutinesCreatedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Rutina creada exitosamente'**
  String get clientRoutinesCreatedSuccess;

  /// No description provided for @clientEditReasonRequired.
  ///
  /// In es, this message translates to:
  /// **'Debes ingresar el motivo o justificación del ajuste.'**
  String get clientEditReasonRequired;

  /// No description provided for @clientEditSavedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Se guardaron los cambios de {name}'**
  String clientEditSavedSuccess(String name);

  /// No description provided for @clientEditSaveError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar el ajuste de racha. Intenta nuevamente.'**
  String get clientEditSaveError;

  /// No description provided for @clientEditDefaultGoal.
  ///
  /// In es, this message translates to:
  /// **'Entrenamiento personalizado'**
  String get clientEditDefaultGoal;

  /// No description provided for @clientEditBackToRoutines.
  ///
  /// In es, this message translates to:
  /// **'Volver a rutinas'**
  String get clientEditBackToRoutines;

  /// No description provided for @clientEditPanelTag.
  ///
  /// In es, this message translates to:
  /// **'PANEL DE EDICIÓN'**
  String get clientEditPanelTag;

  /// No description provided for @clientEditActivePlanBadge.
  ///
  /// In es, this message translates to:
  /// **'PLAN ACTIVO'**
  String get clientEditActivePlanBadge;

  /// No description provided for @clientEditMetricsTitle.
  ///
  /// In es, this message translates to:
  /// **'Métricas del alumno'**
  String get clientEditMetricsTitle;

  /// No description provided for @clientEditMetricsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Ajusta rachas y escudos para gamificación.'**
  String get clientEditMetricsSubtitle;

  /// No description provided for @clientEditCurrentStreakLabel.
  ///
  /// In es, this message translates to:
  /// **'RACHA ACTUAL'**
  String get clientEditCurrentStreakLabel;

  /// No description provided for @clientEditCurrentStreakHint.
  ///
  /// In es, this message translates to:
  /// **'Días activos'**
  String get clientEditCurrentStreakHint;

  /// No description provided for @clientEditLongestStreakLabel.
  ///
  /// In es, this message translates to:
  /// **'RACHA MÁXIMA'**
  String get clientEditLongestStreakLabel;

  /// No description provided for @clientEditLongestStreakHint.
  ///
  /// In es, this message translates to:
  /// **'Récord hist.'**
  String get clientEditLongestStreakHint;

  /// No description provided for @clientEditShieldsLabel.
  ///
  /// In es, this message translates to:
  /// **'ESCUDOS'**
  String get clientEditShieldsLabel;

  /// No description provided for @clientEditShieldsHint.
  ///
  /// In es, this message translates to:
  /// **'Disponibles'**
  String get clientEditShieldsHint;

  /// No description provided for @clientEditReasonLabel.
  ///
  /// In es, this message translates to:
  /// **'RAZÓN DE AJUSTE '**
  String get clientEditReasonLabel;

  /// No description provided for @clientEditReasonHint.
  ///
  /// In es, this message translates to:
  /// **'Escribe el motivo o justificación del ajuste...'**
  String get clientEditReasonHint;

  /// No description provided for @clientEditReasonHelper.
  ///
  /// In es, this message translates to:
  /// **'Obligatorio. Quedará registrado en la auditoría de cambios del alumno.'**
  String get clientEditReasonHelper;

  /// No description provided for @clientEditSaving.
  ///
  /// In es, this message translates to:
  /// **'Guardando...'**
  String get clientEditSaving;

  /// No description provided for @clientEditPreviewTitle.
  ///
  /// In es, this message translates to:
  /// **'VISTA PREVIA'**
  String get clientEditPreviewTitle;

  /// No description provided for @clientEditRegisteredReason.
  ///
  /// In es, this message translates to:
  /// **'RAZÓN REGISTRADA'**
  String get clientEditRegisteredReason;

  /// No description provided for @routineCardCompletedBadge.
  ///
  /// In es, this message translates to:
  /// **'COMPLETADO'**
  String get routineCardCompletedBadge;

  /// No description provided for @routineCardSupersetBadge.
  ///
  /// In es, this message translates to:
  /// **'Serie Combinada #{tag} • {order} de {total}'**
  String routineCardSupersetBadge(String tag, int order, int total);

  /// No description provided for @routineCardClientComment.
  ///
  /// In es, this message translates to:
  /// **'Comentario del cliente:'**
  String get routineCardClientComment;

  /// No description provided for @routineCardSetsTitle.
  ///
  /// In es, this message translates to:
  /// **'Series ({count})'**
  String routineCardSetsTitle(int count);

  /// No description provided for @routineCardSetsProgress.
  ///
  /// In es, this message translates to:
  /// **'{completed} de {total} completadas'**
  String routineCardSetsProgress(int completed, int total);

  /// No description provided for @routineCardSupersetPartners.
  ///
  /// In es, this message translates to:
  /// **'Ejercicios en esta combinación:'**
  String get routineCardSupersetPartners;

  /// No description provided for @routineCardTargetLabel.
  ///
  /// In es, this message translates to:
  /// **'Objetivo'**
  String get routineCardTargetLabel;

  /// No description provided for @routineCardSetDone.
  ///
  /// In es, this message translates to:
  /// **'Hecha'**
  String get routineCardSetDone;

  /// No description provided for @routineCardSetPending.
  ///
  /// In es, this message translates to:
  /// **'Pendiente'**
  String get routineCardSetPending;

  /// No description provided for @routineCardClientDid.
  ///
  /// In es, this message translates to:
  /// **'Cliente realizó: {reps} reps • {weight}'**
  String routineCardClientDid(String reps, String weight);

  /// No description provided for @routineCardDeleteTitle.
  ///
  /// In es, this message translates to:
  /// **'Eliminar rutina'**
  String get routineCardDeleteTitle;

  /// No description provided for @routineCardDeleteConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Seguro que deseas eliminar \"{name}\"?'**
  String routineCardDeleteConfirm(String name);

  /// No description provided for @routineFormUpdateTitle.
  ///
  /// In es, this message translates to:
  /// **'Actualizar Rutina'**
  String get routineFormUpdateTitle;

  /// No description provided for @routineFormSelectMuscleHint.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar grupo muscular'**
  String get routineFormSelectMuscleHint;

  /// No description provided for @routineFormExerciseCreatedSelected.
  ///
  /// In es, this message translates to:
  /// **'Ejercicio \"{name}\" creado y seleccionado'**
  String routineFormExerciseCreatedSelected(String name);

  /// No description provided for @routineFormSelectExerciseHint.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar ejercicio'**
  String get routineFormSelectExerciseHint;

  /// No description provided for @routineFormAssignedDateLabel.
  ///
  /// In es, this message translates to:
  /// **'FECHA ASIGNADA'**
  String get routineFormAssignedDateLabel;

  /// No description provided for @routineFormSupersetTitle.
  ///
  /// In es, this message translates to:
  /// **'Serie Combinada (Superserie)'**
  String get routineFormSupersetTitle;

  /// No description provided for @routineFormSupersetShortDesc.
  ///
  /// In es, this message translates to:
  /// **'Combina ejercicios sin descanso entre ellos.'**
  String get routineFormSupersetShortDesc;

  /// No description provided for @routineFormSupersetIdLabel.
  ///
  /// In es, this message translates to:
  /// **'COMBINACIÓN (IDENTIFICADOR)'**
  String get routineFormSupersetIdLabel;

  /// No description provided for @routineFormSupersetJoinOption.
  ///
  /// In es, this message translates to:
  /// **'Unir a Serie #{tag} ({count, plural, =1{1 ejercicio} other{{count} ejercicios}})'**
  String routineFormSupersetJoinOption(String tag, int count);

  /// No description provided for @routineFormSupersetNewOption.
  ///
  /// In es, this message translates to:
  /// **'Nueva Serie Combinada #{tag}'**
  String routineFormSupersetNewOption(String tag);

  /// No description provided for @routineFormSupersetRestInherited.
  ///
  /// In es, this message translates to:
  /// **'DESCANSO DE LA COMBINACIÓN (Heredado de la serie existente)'**
  String get routineFormSupersetRestInherited;

  /// No description provided for @routineFormSupersetRestEnd.
  ///
  /// In es, this message translates to:
  /// **'DESCANSO AL TERMINAR LA COMBINACIÓN COMPLETA'**
  String get routineFormSupersetRestEnd;

  /// No description provided for @routineFormSupersetRoundRestLabel.
  ///
  /// In es, this message translates to:
  /// **'Descanso de ronda'**
  String get routineFormSupersetRoundRestLabel;

  /// No description provided for @routineFormSupersetJoinInfo.
  ///
  /// In es, this message translates to:
  /// **'Este ejercicio se añadirá como #{order} de la combinación #{tag}. El descanso será de {rest}s al completar toda la ronda.'**
  String routineFormSupersetJoinInfo(int order, String tag, String rest);

  /// No description provided for @routineFormSupersetNewInfo.
  ///
  /// In es, this message translates to:
  /// **'Los ejercicios combinados se realizan seguidos sin descanso. El cronómetro de descanso se activará solo al completar el último ejercicio de la ronda.'**
  String get routineFormSupersetNewInfo;

  /// No description provided for @routineFormCoachNotesLabel.
  ///
  /// In es, this message translates to:
  /// **'NOTAS DEL ENTRENADOR'**
  String get routineFormCoachNotesLabel;

  /// No description provided for @routineFormCoachNotesHint.
  ///
  /// In es, this message translates to:
  /// **'Instrucciones o recomendaciones...'**
  String get routineFormCoachNotesHint;

  /// No description provided for @routineFormSetsTitle.
  ///
  /// In es, this message translates to:
  /// **'SERIES'**
  String get routineFormSetsTitle;

  /// No description provided for @routineFormSetPastedTop.
  ///
  /// In es, this message translates to:
  /// **'Nueva serie pegada arriba'**
  String get routineFormSetPastedTop;

  /// No description provided for @routineFormPasteNew.
  ///
  /// In es, this message translates to:
  /// **'Pegar nueva'**
  String get routineFormPasteNew;

  /// No description provided for @routineFormAddSet.
  ///
  /// In es, this message translates to:
  /// **'Añadir Serie'**
  String get routineFormAddSet;

  /// No description provided for @routineFormSetIndex.
  ///
  /// In es, this message translates to:
  /// **'Serie {number}'**
  String routineFormSetIndex(int number);

  /// No description provided for @routineFormCreateButton.
  ///
  /// In es, this message translates to:
  /// **'Crear Rutina'**
  String get routineFormCreateButton;

  /// No description provided for @routineFormSelectBothError.
  ///
  /// In es, this message translates to:
  /// **'Selecciona grupo muscular y ejercicio'**
  String get routineFormSelectBothError;

  /// No description provided for @routineFormIncompleteSetsError.
  ///
  /// In es, this message translates to:
  /// **'Completa todos los campos de las series'**
  String get routineFormIncompleteSetsError;

  /// No description provided for @routineFormUpdatedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Rutina actualizada exitosamente'**
  String get routineFormUpdatedSuccess;

  /// No description provided for @legalDocTitle.
  ///
  /// In es, this message translates to:
  /// **'Documentación Legal'**
  String get legalDocTitle;

  /// No description provided for @legalOfficialBadge.
  ///
  /// In es, this message translates to:
  /// **'DOCUMENTACIÓN OFICIAL'**
  String get legalOfficialBadge;

  /// No description provided for @legalEffectiveDateLabel.
  ///
  /// In es, this message translates to:
  /// **'Vigencia: Agosto 2026'**
  String get legalEffectiveDateLabel;

  /// No description provided for @legalEffectiveDateFull.
  ///
  /// In es, this message translates to:
  /// **'Vigencia: Agosto de 2026'**
  String get legalEffectiveDateFull;

  /// No description provided for @legalHeaderTitle.
  ///
  /// In es, this message translates to:
  /// **'Términos, Privacidad & Exención Médica'**
  String get legalHeaderTitle;

  /// No description provided for @legalHeaderSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Regulaciones de acceso, deberes de usuario, exención de responsabilidad de salud y protección de datos para nuestra comunidad Gente Fit.'**
  String get legalHeaderSubtitle;

  /// No description provided for @legalTabTerms.
  ///
  /// In es, this message translates to:
  /// **'1. Términos de Uso'**
  String get legalTabTerms;

  /// No description provided for @legalTabPrivacyFull.
  ///
  /// In es, this message translates to:
  /// **'2. Política de Privacidad'**
  String get legalTabPrivacyFull;

  /// No description provided for @legalTabPrivacyShort.
  ///
  /// In es, this message translates to:
  /// **'2. Privacidad'**
  String get legalTabPrivacyShort;

  /// No description provided for @legalDialogIntroTerms.
  ///
  /// In es, this message translates to:
  /// **'Bienvenido a PYROSFIT. Estos Términos y Condiciones regulan el acceso y uso de nuestra aplicación móvil para nuestra comunidad de Gente Fit.'**
  String get legalDialogIntroTerms;

  /// No description provided for @legalDialogIntroPrivacy.
  ///
  /// In es, this message translates to:
  /// **'En PYROSFIT, valoramos profundamente la privacidad de nuestra comunidad. Esta política describe cómo recopilamos, usamos y protegemos tu información.'**
  String get legalDialogIntroPrivacy;

  /// No description provided for @legalFullPageButton.
  ///
  /// In es, this message translates to:
  /// **'Página completa'**
  String get legalFullPageButton;

  /// No description provided for @legalAcceptButton.
  ///
  /// In es, this message translates to:
  /// **'Aceptar'**
  String get legalAcceptButton;

  /// No description provided for @legalSupportCardTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Dudas o consultas legales?'**
  String get legalSupportCardTitle;

  /// No description provided for @legalSupportCardEmail.
  ///
  /// In es, this message translates to:
  /// **'Escríbenos a {email}'**
  String legalSupportCardEmail(String email);

  /// No description provided for @legalFooterCopyright.
  ///
  /// In es, this message translates to:
  /// **'© {year} PyrosFit by GeekSolutions. Todos los derechos reservados.'**
  String legalFooterCopyright(int year);

  /// No description provided for @legalMedicalTitle.
  ///
  /// In es, this message translates to:
  /// **'1.3 Exención de Responsabilidad Médica'**
  String get legalMedicalTitle;

  /// No description provided for @legalMedicalImportantBadge.
  ///
  /// In es, this message translates to:
  /// **'IMPORTANTE'**
  String get legalMedicalImportantBadge;

  /// No description provided for @legalMedicalNotDoctorsLabel.
  ///
  /// In es, this message translates to:
  /// **'No somos profesionales médicos: '**
  String get legalMedicalNotDoctorsLabel;

  /// No description provided for @legalMedicalNotDoctorsBody.
  ///
  /// In es, this message translates to:
  /// **'El contenido, rutinas y herramientas de PYROSFIT tienen fines informativos y motivacionales. No constituyen asesoramiento médico, diagnóstico o tratamiento.'**
  String get legalMedicalNotDoctorsBody;

  /// No description provided for @legalMedicalConsultLabel.
  ///
  /// In es, this message translates to:
  /// **'Consulta previa: '**
  String get legalMedicalConsultLabel;

  /// No description provided for @legalMedicalConsultBody.
  ///
  /// In es, this message translates to:
  /// **'Debes consultar a un médico antes de iniciar programas de entrenamiento o cambios en tu dieta, especialmente si tienes condiciones preexistentes.'**
  String get legalMedicalConsultBody;

  /// No description provided for @legalMedicalUserRiskLabel.
  ///
  /// In es, this message translates to:
  /// **'Riesgo del usuario: '**
  String get legalMedicalUserRiskLabel;

  /// No description provided for @legalMedicalUserRiskBody.
  ///
  /// In es, this message translates to:
  /// **'La práctica de las rutinas se realiza bajo tu propia cuenta y riesgo. PYROSFIT no asume responsabilidad por lesiones derivadas de los ejercicios.'**
  String get legalMedicalUserRiskBody;

  /// No description provided for @releaseNotesScreenTitle.
  ///
  /// In es, this message translates to:
  /// **'HISTORIAL DE NOVEDADES'**
  String get releaseNotesScreenTitle;

  /// No description provided for @releaseNotesCurrentBadge.
  ///
  /// In es, this message translates to:
  /// **'ACTUAL'**
  String get releaseNotesCurrentBadge;

  /// No description provided for @releaseNotesWhatsNewHeader.
  ///
  /// In es, this message translates to:
  /// **'NOVEDADES'**
  String get releaseNotesWhatsNewHeader;

  /// No description provided for @releaseNotesGotItTrain.
  ///
  /// In es, this message translates to:
  /// **'¡ENTENDIDO, A ENTRENAR!'**
  String get releaseNotesGotItTrain;

  /// No description provided for @releaseTypeFeature.
  ///
  /// In es, this message translates to:
  /// **'NUEVO'**
  String get releaseTypeFeature;

  /// No description provided for @releaseTypeImprovement.
  ///
  /// In es, this message translates to:
  /// **'MEJORA'**
  String get releaseTypeImprovement;

  /// No description provided for @releaseTypeFix.
  ///
  /// In es, this message translates to:
  /// **'CORRECCIÓN'**
  String get releaseTypeFix;

  /// No description provided for @releaseTypeUi.
  ///
  /// In es, this message translates to:
  /// **'DISEÑO'**
  String get releaseTypeUi;

  /// No description provided for @releaseTypePerformance.
  ///
  /// In es, this message translates to:
  /// **'RENDIMIENTO'**
  String get releaseTypePerformance;

  /// No description provided for @releaseAudienceAll.
  ///
  /// In es, this message translates to:
  /// **'TODOS'**
  String get releaseAudienceAll;

  /// No description provided for @releaseAudienceStudent.
  ///
  /// In es, this message translates to:
  /// **'CLIENTE'**
  String get releaseAudienceStudent;

  /// No description provided for @releaseAudienceCoach.
  ///
  /// In es, this message translates to:
  /// **'COACH'**
  String get releaseAudienceCoach;

  /// No description provided for @profileUnauthorized.
  ///
  /// In es, this message translates to:
  /// **'No autorizado'**
  String get profileUnauthorized;

  /// No description provided for @profileAppBarTitle.
  ///
  /// In es, this message translates to:
  /// **'PERFIL'**
  String get profileAppBarTitle;

  /// No description provided for @profileMyStudents.
  ///
  /// In es, this message translates to:
  /// **'Mis Alumnos'**
  String get profileMyStudents;

  /// No description provided for @profileCoachDefaultName.
  ///
  /// In es, this message translates to:
  /// **'Entrenador'**
  String get profileCoachDefaultName;

  /// No description provided for @profileCoachDefaultBio.
  ///
  /// In es, this message translates to:
  /// **'Entrena con propósito. Progresa sin excusas.'**
  String get profileCoachDefaultBio;

  /// No description provided for @profileTourCoachHeroTitle.
  ///
  /// In es, this message translates to:
  /// **'Identidad y Portada'**
  String get profileTourCoachHeroTitle;

  /// No description provided for @profileTourCoachHeroDesc.
  ///
  /// In es, this message translates to:
  /// **'Personaliza tu portada, foto de perfil y lema público visible para todos tus alumnos.'**
  String get profileTourCoachHeroDesc;

  /// No description provided for @profileTourCoachKpisTitle.
  ///
  /// In es, this message translates to:
  /// **'Métricas de Impacto'**
  String get profileTourCoachKpisTitle;

  /// No description provided for @profileTourCoachKpisDesc.
  ///
  /// In es, this message translates to:
  /// **'Supervisa de un vistazo el total de alumnos asignados, alumnos activos y aquellos que necesitan seguimiento prioritario.'**
  String get profileTourCoachKpisDesc;

  /// No description provided for @profileTourCoachTabsTitle.
  ///
  /// In es, this message translates to:
  /// **'Herramientas de Coach'**
  String get profileTourCoachTabsTitle;

  /// No description provided for @profileTourCoachTabsDesc.
  ///
  /// In es, this message translates to:
  /// **'Accede a tu enlace y código QR de invitación rápida, información de marca deportiva y detalles de tu cuenta.'**
  String get profileTourCoachTabsDesc;

  /// No description provided for @profileTabMyBrand.
  ///
  /// In es, this message translates to:
  /// **'Mi Marca'**
  String get profileTabMyBrand;

  /// No description provided for @profileTabLinkQr.
  ///
  /// In es, this message translates to:
  /// **'Enlace & QR'**
  String get profileTabLinkQr;

  /// No description provided for @profileTabAccount.
  ///
  /// In es, this message translates to:
  /// **'Cuenta'**
  String get profileTabAccount;

  /// No description provided for @profileTabMetrics.
  ///
  /// In es, this message translates to:
  /// **'Métricas'**
  String get profileTabMetrics;

  /// No description provided for @profileTabGoals.
  ///
  /// In es, this message translates to:
  /// **'Objetivos'**
  String get profileTabGoals;

  /// No description provided for @profileCoachBannerPlaceholder.
  ///
  /// In es, this message translates to:
  /// **'PORTADA DE ENTRENADOR'**
  String get profileCoachBannerPlaceholder;

  /// No description provided for @profileChangeCover.
  ///
  /// In es, this message translates to:
  /// **'Cambiar portada'**
  String get profileChangeCover;

  /// No description provided for @profileUploadCover.
  ///
  /// In es, this message translates to:
  /// **'Subir portada'**
  String get profileUploadCover;

  /// No description provided for @profileCertifiedCoachBadge.
  ///
  /// In es, this message translates to:
  /// **'COACH CERTIFICADO'**
  String get profileCertifiedCoachBadge;

  /// No description provided for @profileCancelEdit.
  ///
  /// In es, this message translates to:
  /// **'Cancelar edición'**
  String get profileCancelEdit;

  /// No description provided for @profileEditProfile.
  ///
  /// In es, this message translates to:
  /// **'Editar Perfil'**
  String get profileEditProfile;

  /// No description provided for @profileAboutMyBrand.
  ///
  /// In es, this message translates to:
  /// **'Sobre mi marca'**
  String get profileAboutMyBrand;

  /// No description provided for @profileEditingInfoBadge.
  ///
  /// In es, this message translates to:
  /// **'Editando información'**
  String get profileEditingInfoBadge;

  /// No description provided for @profileSloganBioLabel.
  ///
  /// In es, this message translates to:
  /// **'ESLOGAN / BIOGRAFÍA'**
  String get profileSloganBioLabel;

  /// No description provided for @profileNoBioRecorded.
  ///
  /// In es, this message translates to:
  /// **'Sin eslogan o biografía registrada.'**
  String get profileNoBioRecorded;

  /// No description provided for @profileCertificationsLabel.
  ///
  /// In es, this message translates to:
  /// **'CERTIFICACIONES'**
  String get profileCertificationsLabel;

  /// No description provided for @profileNoCertifications.
  ///
  /// In es, this message translates to:
  /// **'Sin certificaciones registradas.'**
  String get profileNoCertifications;

  /// No description provided for @profileSubStatSessionsWeek.
  ///
  /// In es, this message translates to:
  /// **'Sesiones/sem'**
  String get profileSubStatSessionsWeek;

  /// No description provided for @profileSubStatRetention.
  ///
  /// In es, this message translates to:
  /// **'Retención'**
  String get profileSubStatRetention;

  /// No description provided for @profileSubStatAvgStreak.
  ///
  /// In es, this message translates to:
  /// **'Racha media'**
  String get profileSubStatAvgStreak;

  /// No description provided for @profileBioHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: Entrena con propósito. Progresa sin excusas.'**
  String get profileBioHint;

  /// No description provided for @profileCertificationsEditLabel.
  ///
  /// In es, this message translates to:
  /// **'CERTIFICACIONES (SEPARADAS POR COMA)'**
  String get profileCertificationsEditLabel;

  /// No description provided for @profileCertificationsHint.
  ///
  /// In es, this message translates to:
  /// **'Personal Trainer, Nutrición deportiva, Crossfit L1'**
  String get profileCertificationsHint;

  /// No description provided for @profileTagPreviewLabel.
  ///
  /// In es, this message translates to:
  /// **'VISTA PREVIA DE ETIQUETAS:'**
  String get profileTagPreviewLabel;

  /// No description provided for @profileYearsExperienceLabel.
  ///
  /// In es, this message translates to:
  /// **'AÑOS DE EXPERIENCIA'**
  String get profileYearsExperienceLabel;

  /// No description provided for @profileYearsExperienceHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: 5'**
  String get profileYearsExperienceHint;

  /// No description provided for @profileYearsExperienceHelper.
  ///
  /// In es, this message translates to:
  /// **'Años de trayectoria ejerciendo como entrenador.'**
  String get profileYearsExperienceHelper;

  /// No description provided for @profileAccessCodeTitle.
  ///
  /// In es, this message translates to:
  /// **'Código de acceso'**
  String get profileAccessCodeTitle;

  /// No description provided for @profileGeneratingQr.
  ///
  /// In es, this message translates to:
  /// **'Generando QR...'**
  String get profileGeneratingQr;

  /// No description provided for @profileQrInstructions.
  ///
  /// In es, this message translates to:
  /// **'Muéstrale el QR a tus alumnos o comparte el enlace directo para que se unan a tu equipo.'**
  String get profileQrInstructions;

  /// No description provided for @profileLinkCopiedButton.
  ///
  /// In es, this message translates to:
  /// **'¡Enlace copiado!'**
  String get profileLinkCopiedButton;

  /// No description provided for @profileCopyRegisterLink.
  ///
  /// In es, this message translates to:
  /// **'Copiar enlace de registro'**
  String get profileCopyRegisterLink;

  /// No description provided for @profileTourStudentHeroTitle.
  ///
  /// In es, this message translates to:
  /// **'Tus Indicadores Clave'**
  String get profileTourStudentHeroTitle;

  /// No description provided for @profileTourStudentHeroDesc.
  ///
  /// In es, this message translates to:
  /// **'Consulta rápida de tu Edad, Peso, Estatura (en m y cm) e IMC clasificado con semáforo de salud.'**
  String get profileTourStudentHeroDesc;

  /// No description provided for @profileDefaultUserName.
  ///
  /// In es, this message translates to:
  /// **'Usuario'**
  String get profileDefaultUserName;

  /// No description provided for @profileStatAge.
  ///
  /// In es, this message translates to:
  /// **'Edad'**
  String get profileStatAge;

  /// No description provided for @profileStatWeight.
  ///
  /// In es, this message translates to:
  /// **'Peso'**
  String get profileStatWeight;

  /// No description provided for @profileStatHeight.
  ///
  /// In es, this message translates to:
  /// **'Altura'**
  String get profileStatHeight;

  /// No description provided for @profileStatBmi.
  ///
  /// In es, this message translates to:
  /// **'IMC'**
  String get profileStatBmi;

  /// No description provided for @profileTourUpdateMeasuresTitle.
  ///
  /// In es, this message translates to:
  /// **'Actualiza tus Medidas'**
  String get profileTourUpdateMeasuresTitle;

  /// No description provided for @profileTourUpdateMeasuresDesc.
  ///
  /// In es, this message translates to:
  /// **'Toca aquí para registrar nuevos pesajes, ajustar tu estatura o cambiar tu nivel de actividad física.'**
  String get profileTourUpdateMeasuresDesc;

  /// No description provided for @profileBodyCompHeader.
  ///
  /// In es, this message translates to:
  /// **'COMPOSICIÓN CORPORAL & BIOMETRÍA'**
  String get profileBodyCompHeader;

  /// No description provided for @profileBodyCompSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Métricas antropométricas y estimaciones metabólicas'**
  String get profileBodyCompSubtitle;

  /// No description provided for @profileTourBodyCompTitle.
  ///
  /// In es, this message translates to:
  /// **'Composición Corporal'**
  String get profileTourBodyCompTitle;

  /// No description provided for @profileTourBodyCompDesc.
  ///
  /// In es, this message translates to:
  /// **'Revisa tu peso, altura con equivalencia métrica, % de grasa e IMC clasificado por los rangos de la OMS.'**
  String get profileTourBodyCompDesc;

  /// No description provided for @profileBaseMetricsHeader.
  ///
  /// In es, this message translates to:
  /// **'MÉTRICAS BASE'**
  String get profileBaseMetricsHeader;

  /// No description provided for @profileEquivalentTo.
  ///
  /// In es, this message translates to:
  /// **'Equivale a {value}'**
  String profileEquivalentTo(String value);

  /// No description provided for @profileBodyFatPercentLabel.
  ///
  /// In es, this message translates to:
  /// **'% DE GRASA'**
  String get profileBodyFatPercentLabel;

  /// No description provided for @profileTourMetabolismTitle.
  ///
  /// In es, this message translates to:
  /// **'Metabolismo & Gasto Diario'**
  String get profileTourMetabolismTitle;

  /// No description provided for @profileTourMetabolismDesc.
  ///
  /// In es, this message translates to:
  /// **'Descubre cuántos kilos son de masa magra vs grasa, las calorías que quemas en reposo (TMB) y tu gasto diario total (TDEE).'**
  String get profileTourMetabolismDesc;

  /// No description provided for @profileMassDistributionHeader.
  ///
  /// In es, this message translates to:
  /// **'DISTRIBUCIÓN DE MASA ESTIMADA'**
  String get profileMassDistributionHeader;

  /// No description provided for @profileFatFreeSubtitle.
  ///
  /// In es, this message translates to:
  /// **'{percent} libre de grasa'**
  String profileFatFreeSubtitle(String percent);

  /// No description provided for @profileBodyFatSubtitle.
  ///
  /// In es, this message translates to:
  /// **'{percent} grasa corporal'**
  String profileBodyFatSubtitle(String percent);

  /// No description provided for @profileMetabolismHeader.
  ///
  /// In es, this message translates to:
  /// **'METABOLISMO & GASTO ENERGÉTICO'**
  String get profileMetabolismHeader;

  /// No description provided for @profileBmrSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Gasto calórico en reposo'**
  String get profileBmrSubtitle;

  /// No description provided for @profileTdeeSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Mantenimiento con actividad'**
  String get profileTdeeSubtitle;

  /// No description provided for @profileHealthyWeightHeader.
  ///
  /// In es, this message translates to:
  /// **'PESO SALUDABLE ESTIMADO (OMS)'**
  String get profileHealthyWeightHeader;

  /// No description provided for @profileHealthyWeightDesc.
  ///
  /// In es, this message translates to:
  /// **'Rango recomendado según IMC normopeso (18.5 - 24.9) para tu estatura.'**
  String get profileHealthyWeightDesc;

  /// No description provided for @profileHabitsHealthHeader.
  ///
  /// In es, this message translates to:
  /// **'HÁBITOS & ANTECEDENTES DE SALUD'**
  String get profileHabitsHealthHeader;

  /// No description provided for @profileHabitsHealthSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Información clínica para entrenar con seguridad'**
  String get profileHabitsHealthSubtitle;

  /// No description provided for @profileRegisteredMedicalCondition.
  ///
  /// In es, this message translates to:
  /// **'Condición Médica Registrada:'**
  String get profileRegisteredMedicalCondition;

  /// No description provided for @profileGeneralNotesLabel.
  ///
  /// In es, this message translates to:
  /// **'Notas Generales:'**
  String get profileGeneralNotesLabel;

  /// No description provided for @profileNoRestrictiveConditions.
  ///
  /// In es, this message translates to:
  /// **'Sin condiciones médicas ni alergias restrictivas registradas.'**
  String get profileNoRestrictiveConditions;

  /// No description provided for @profileUpdateDataTitle.
  ///
  /// In es, this message translates to:
  /// **'Actualizar Datos & Biometría'**
  String get profileUpdateDataTitle;

  /// No description provided for @profileUpdateDataSubtitle.
  ///
  /// In es, this message translates to:
  /// **'El IMC y métricas metabólicas se recalcularán al guardar.'**
  String get profileUpdateDataSubtitle;

  /// No description provided for @profileHeightFieldLabel.
  ///
  /// In es, this message translates to:
  /// **'Altura (cm o m - ej. 175 o 1.75)'**
  String get profileHeightFieldLabel;

  /// No description provided for @profileBodyFatFieldLabel.
  ///
  /// In es, this message translates to:
  /// **'% de grasa'**
  String get profileBodyFatFieldLabel;

  /// No description provided for @profileActivityFieldLabel.
  ///
  /// In es, this message translates to:
  /// **'Nivel de actividad (sedentary, light, moderate, active, very_active)'**
  String get profileActivityFieldLabel;

  /// No description provided for @profileMedicalConditionsFieldLabel.
  ///
  /// In es, this message translates to:
  /// **'Condiciones médicas'**
  String get profileMedicalConditionsFieldLabel;

  /// No description provided for @profileAllergiesFieldLabel.
  ///
  /// In es, this message translates to:
  /// **'Alergias'**
  String get profileAllergiesFieldLabel;

  /// No description provided for @profileExperienceFieldLabel.
  ///
  /// In es, this message translates to:
  /// **'Experiencia'**
  String get profileExperienceFieldLabel;

  /// No description provided for @profileNotesFieldLabel.
  ///
  /// In es, this message translates to:
  /// **'Notas'**
  String get profileNotesFieldLabel;

  /// No description provided for @profileChangesSavedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Cambios guardados con éxito'**
  String get profileChangesSavedSuccess;

  /// No description provided for @profileSaveError.
  ///
  /// In es, this message translates to:
  /// **'Error al guardar los datos'**
  String get profileSaveError;

  /// No description provided for @profileSaveErrorDetail.
  ///
  /// In es, this message translates to:
  /// **'Error al guardar datos: {detail}'**
  String profileSaveErrorDetail(String detail);

  /// No description provided for @profileCoachKpiStudents.
  ///
  /// In es, this message translates to:
  /// **'Alumnos'**
  String get profileCoachKpiStudents;

  /// No description provided for @profileCoachKpiRoutines.
  ///
  /// In es, this message translates to:
  /// **'Rutinas'**
  String get profileCoachKpiRoutines;

  /// No description provided for @profileCoachKpiRating.
  ///
  /// In es, this message translates to:
  /// **'Rating'**
  String get profileCoachKpiRating;

  /// No description provided for @profileCoachKpiExp.
  ///
  /// In es, this message translates to:
  /// **'Exp.'**
  String get profileCoachKpiExp;

  /// No description provided for @profileYearsCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 año} other{{count} años}}'**
  String profileYearsCount(int count);

  /// No description provided for @profilePhotoSheetTitle.
  ///
  /// In es, this message translates to:
  /// **'Foto de Perfil'**
  String get profilePhotoSheetTitle;

  /// No description provided for @profileChooseGallery.
  ///
  /// In es, this message translates to:
  /// **'Elegir de la galería'**
  String get profileChooseGallery;

  /// No description provided for @profileTakePhoto.
  ///
  /// In es, this message translates to:
  /// **'Tomar foto con la cámara'**
  String get profileTakePhoto;

  /// No description provided for @profileDeleteCurrentPhoto.
  ///
  /// In es, this message translates to:
  /// **'Eliminar foto actual'**
  String get profileDeleteCurrentPhoto;

  /// No description provided for @profileSavingPhotoCloud.
  ///
  /// In es, this message translates to:
  /// **'Guardando foto en la nube...'**
  String get profileSavingPhotoCloud;

  /// No description provided for @profilePhotoUpdatedSuccess.
  ///
  /// In es, this message translates to:
  /// **'¡Foto de perfil actualizada con éxito!'**
  String get profilePhotoUpdatedSuccess;

  /// No description provided for @profilePhotoUploadError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo subir la foto de perfil. Intenta nuevamente.'**
  String get profilePhotoUploadError;

  /// No description provided for @profilePhotoDeleted.
  ///
  /// In es, this message translates to:
  /// **'Foto de perfil eliminada'**
  String get profilePhotoDeleted;

  /// No description provided for @profilePhotoDeleteError.
  ///
  /// In es, this message translates to:
  /// **'Error al eliminar la foto de perfil'**
  String get profilePhotoDeleteError;

  /// No description provided for @profileBannerSheetTitle.
  ///
  /// In es, this message translates to:
  /// **'Imagen de Portada / Banner'**
  String get profileBannerSheetTitle;

  /// No description provided for @profileSavingBannerCloud.
  ///
  /// In es, this message translates to:
  /// **'Guardando banner en la nube...'**
  String get profileSavingBannerCloud;

  /// No description provided for @profileBannerUpdatedSuccess.
  ///
  /// In es, this message translates to:
  /// **'¡Banner actualizado con éxito!'**
  String get profileBannerUpdatedSuccess;

  /// No description provided for @profileBannerUploadError.
  ///
  /// In es, this message translates to:
  /// **'Error al subir banner: {error}'**
  String profileBannerUploadError(String error);

  /// No description provided for @profileRemovingBanner.
  ///
  /// In es, this message translates to:
  /// **'Eliminando banner...'**
  String get profileRemovingBanner;

  /// No description provided for @profileBannerRemovedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Banner eliminado correctamente'**
  String get profileBannerRemovedSuccess;

  /// No description provided for @profileBannerRemoveError.
  ///
  /// In es, this message translates to:
  /// **'Error al eliminar el banner'**
  String get profileBannerRemoveError;

  /// No description provided for @exerciseTagVariant.
  ///
  /// In es, this message translates to:
  /// **'Variante'**
  String get exerciseTagVariant;

  /// No description provided for @exerciseTagBase.
  ///
  /// In es, this message translates to:
  /// **'Base'**
  String get exerciseTagBase;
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

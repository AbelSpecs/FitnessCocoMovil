// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonSave => 'Guardar';

  @override
  String get commonConfirm => 'Confirmar';

  @override
  String get commonRetry => 'Reintentar';

  @override
  String get commonClose => 'Cerrar';

  @override
  String get commonDelete => 'Eliminar';

  @override
  String get commonEdit => 'Editar';

  @override
  String get commonLoading => 'Cargando...';

  @override
  String get commonLoadingShort => 'Cargando';

  @override
  String get commonError => 'Error';

  @override
  String get commonUnderstood => 'Entendido';

  @override
  String get commonComingSoon => 'Próximamente';

  @override
  String get commonSend => 'Enviar';

  @override
  String get commonSending => 'Enviando...';

  @override
  String get commonNext => 'Siguiente';

  @override
  String get commonPrevious => 'Anterior';

  @override
  String get commonRequiredField => 'Campo requerido';

  @override
  String commonCopyright(int year) {
    return '© $year PyrosFit. Todos los derechos reservados.';
  }

  @override
  String get navHome => 'Inicio';

  @override
  String get navClients => 'Clientes';

  @override
  String get navRoutine => 'Rutina';

  @override
  String get navRanking => 'Podio';

  @override
  String get navProfile => 'Perfil';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languageDialogTitle => 'Seleccionar idioma';

  @override
  String get languageAuto => 'Automático (según región)';

  @override
  String get languageAutoSubtitle =>
      'Usa el idioma configurado en tu dispositivo';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageEnglish => 'English';

  @override
  String get profileAccountSecurity => 'Cuenta y Seguridad';

  @override
  String get profileUserRole => 'Rol de usuario';

  @override
  String get profileRoleCoach => 'Entrenador (Coach)';

  @override
  String get profileRoleStudent => 'Alumno';

  @override
  String get profileMember => 'Miembro';

  @override
  String get profileMemberSubtitle => 'Gestiona tu membresía';

  @override
  String get profileSupport => 'Soporte y Reportar Bug';

  @override
  String get profileSupportSubtitle =>
      'Enviar un reporte de error o sugerencia';

  @override
  String get profileTerms => 'Términos & Privacidad';

  @override
  String get profileTermsSubtitle =>
      'Condiciones de servicio y política de datos';

  @override
  String get profileDeleteAccount => 'Dar de baja mi cuenta';

  @override
  String get profileDeleteAccountSubtitle =>
      'Eliminar permanentemente tu cuenta y datos';

  @override
  String get profileLogout => 'Cerrar sesión';

  @override
  String get supportTitleTicket => 'Soporte y Reporte de Bugs';

  @override
  String get supportTitleDelete => 'Dar de baja mi cuenta';

  @override
  String get supportTitlePayments => 'Pagos';

  @override
  String get supportReload => 'Recargar';

  @override
  String get supportLoadErrorTitle => 'No se pudo cargar el portal de soporte';

  @override
  String get supportLoadErrorSubtitle =>
      'Verifica tu conexión a internet e intenta nuevamente.';

  @override
  String get supportLoadingPortal => 'Abriendo portal...';

  @override
  String get errorTitle => 'Algo salió mal';

  @override
  String get errorSubtitle =>
      'Ocurrió un error inesperado. Por favor, intenta nuevamente.';

  @override
  String get errorTryAgain => 'Intentar de nuevo';

  @override
  String get errorGoHome => 'Ir al inicio';

  @override
  String get authLoginSuccess => '¡Logueado con éxito!';

  @override
  String get authLoginTitle => 'Iniciar Sesión';

  @override
  String get authLoginSubtitle => 'Ingresa tus credenciales para continuar';

  @override
  String get authUsernameLabel => 'Usuario';

  @override
  String get authUsernameHint => 'usuario';

  @override
  String get authPasswordLabel => 'Contraseña';

  @override
  String get authForgotPasswordLink => '¿Olvidaste tu contraseña?';

  @override
  String get authAcceptTermsPrefix => 'He leído y acepto los ';

  @override
  String get authTermsAndConditions => 'Términos y Condiciones';

  @override
  String get authAcceptTermsAnd => ' y la ';

  @override
  String get authPrivacyPolicy => 'Política de Privacidad';

  @override
  String get authSignInButton => 'Ingresar';

  @override
  String get authAreYouCoach => '¿Eres entrenador? ';

  @override
  String get authRegisterHere => 'Regístrate Aquí';

  @override
  String get authWantToTrain => '¿Quieres entrenar? ';

  @override
  String get authCreateAccountHere => 'Crea tu cuenta Aquí';

  @override
  String get authClientInviteNote =>
      '* Si eres cliente, pídele a tu entrenador que te comparta el link de registro.';

  @override
  String get authRegisterCoachTitle => 'Crear Cuenta';

  @override
  String get authRegisterStudentTitle => 'Información Personal';

  @override
  String get authRegisterStudentSubtitle =>
      'Cuéntanos sobre ti para personalizar tu entrenamiento';

  @override
  String get authRegisterSuccessTitle => '¡Registro exitoso!';

  @override
  String authRegisterCoachSuccessMessage(String firstName) {
    return 'Gracias $firstName, tu cuenta de entrenador ha sido creada correctamente. Ya puedes iniciar sesión.';
  }

  @override
  String authRegisterStudentSuccessMessage(String firstName) {
    return 'Gracias $firstName, tus datos se han registrado correctamente. Ya puedes iniciar sesión.';
  }

  @override
  String get authRegisterUserIdError =>
      'No se pudo obtener el identificador del usuario registrado.';

  @override
  String get authRegisterButton => 'Registrar';

  @override
  String get authAlreadyHaveAccount => '¿Ya tienes cuenta? ';

  @override
  String get authSignInLink => 'Inicia sesión';

  @override
  String authStep1Title(int total) {
    return 'Paso 1 de $total: Información básica';
  }

  @override
  String authStep2Title(int total) {
    return 'Paso 2 de $total: Información adicional';
  }

  @override
  String get authStep3Title => 'Paso 3 de 3: Entrenamiento';

  @override
  String get authFirstNameLabel => 'Nombre';

  @override
  String get authLastNameLabel => 'Apellido';

  @override
  String get authEmailLabel => 'Email';

  @override
  String get authEmailHint => 'tu@email.com';

  @override
  String get authUsernameInputHint => 'Nombre de usuario';

  @override
  String get authConfirmPasswordLabel => 'Confirmar Contraseña';

  @override
  String get authBirthdateLabel => 'Fecha de Nacimiento';

  @override
  String get authBirthdateHint => 'Selecciona tu fecha';

  @override
  String get authCountryLabel => 'País';

  @override
  String get authCountryHint => 'Selecciona tu país';

  @override
  String get authCityLabel => 'Ciudad';

  @override
  String get authCityHint => 'Selecciona la ciudad';

  @override
  String get authPhoneLabel => 'Teléfono';

  @override
  String get authAddressLabel => 'Dirección';

  @override
  String get authWeightKgLabel => 'Peso (kg)';

  @override
  String get authGoalsLabel => 'Objetivos';

  @override
  String get goalMuscle => 'Ganancia muscular';

  @override
  String get goalFatLoss => 'Perder grasa';

  @override
  String get goalStrength => 'Ganar fuerza';

  @override
  String get goalEndurance => 'Ganar resistencia';

  @override
  String get authErrFirstNameRequired => 'El nombre es obligatorio';

  @override
  String get authErrLastNameRequired => 'El apellido es obligatorio';

  @override
  String get authErrEmailRequired => 'El email es obligatorio';

  @override
  String get authErrEmailInvalid => 'Introduce un correo electrónico válido';

  @override
  String get authErrUsernameRequired => 'El usuario es obligatorio';

  @override
  String get authErrPasswordMismatch => 'Las contraseñas no coinciden';

  @override
  String get authErrPasswordMinLength =>
      'La contraseña debe tener al menos 8 caracteres';

  @override
  String get authErrBirthdateRequired => 'Selecciona una fecha de nacimiento';

  @override
  String get authErrBirthdateInvalid =>
      'Ingresa una fecha de nacimiento válida';

  @override
  String get authErrCountryRequired => 'Selecciona un país';

  @override
  String get authErrCityRequired => 'Selecciona una ciudad';

  @override
  String get authErrPhoneCodeRequired => 'El código de teléfono es obligatorio';

  @override
  String get authErrPhoneRequired => 'El teléfono es obligatorio';

  @override
  String authErrPhoneDigits(int digits, String country) {
    return 'El número de teléfono debe tener $digits dígitos para $country';
  }

  @override
  String get authErrSelectedCountry => 'el país seleccionado';

  @override
  String get authErrAddressRequired => 'La dirección es obligatoria';

  @override
  String get authErrWeightRange => 'El peso debe estar entre 30 y 300 kg';

  @override
  String get authErrGoalRequired => 'Debes seleccionar un objetivo';

  @override
  String get authForgotHeader => 'RECUPERACIÓN DE CONTRASEÑA';

  @override
  String get authForgotTitle => '¿Olvidaste tu contraseña?';

  @override
  String get authForgotSubtitle =>
      'No te preocupes. Ingresa tu correo electrónico y te enviaremos un enlace seguro para restablecerla.';

  @override
  String get authForgotEmailLabel => 'CORREO ELECTRÓNICO';

  @override
  String get authForgotEmailHint => 'tu@correo.com';

  @override
  String get authForgotEmailEmpty => 'Por favor ingresa tu correo electrónico';

  @override
  String get authForgotEmailInvalid => 'Ingresa un correo electrónico válido';

  @override
  String get authForgotSendLink => 'Enviar enlace de recuperación';

  @override
  String get authForgotBackToLogin => 'Volver a Iniciar Sesión';

  @override
  String get authForgotResendSuccess =>
      'Correo de recuperación reenviado con éxito.';

  @override
  String get authForgotEmailSentBadge => 'CORREO ENVIADO';

  @override
  String get authForgotCheckInboxTitle => '¡Revisa tu bandeja!';

  @override
  String authForgotCheckInboxSubtitle(String email) {
    return 'Hemos enviado un mensaje a $email con el enlace seguro para restablecer tu contraseña.';
  }

  @override
  String get authForgotLinkValidityTitle => 'Vigencia del enlace:';

  @override
  String get authForgotLinkValidityDesc =>
      'Por motivos de seguridad, el enlace expirará en 2 horas. Si no lo encuentras en tu bandeja principal, revisa tu carpeta de Spam.';

  @override
  String authForgotResendCountdown(int seconds) {
    return 'Reenviar en (${seconds}s)';
  }

  @override
  String get authForgotResendPrompt => '¿No recibiste el correo? Reenviar';

  @override
  String get authForgotBackToSignIn => 'Volver al Inicio de Sesión';

  @override
  String get authResetHeader => 'RESTABLECER CONTRASEÑA';

  @override
  String get authResetTitle => 'Crea tu nueva contraseña';

  @override
  String get authResetSubtitle =>
      'Ingresa tu nueva clave de acceso para tu cuenta de PyrosFit.';

  @override
  String get authResetMissingToken =>
      'El enlace no contiene el token o código de restablecimiento requerido.';

  @override
  String get authResetNewPasswordLabel => 'NUEVA CONTRASEÑA';

  @override
  String get authResetMinLengthHint => 'Mínimo 8 caracteres';

  @override
  String get authResetStrongPasswordHint =>
      'Incluye mayúsculas y números (recomendado)';

  @override
  String get authResetConfirmPasswordLabel => 'CONFIRMAR CONTRASEÑA';

  @override
  String get authResetPasswordsMatch => 'Coinciden';

  @override
  String get authResetRepeatPasswordHint => 'Repite la contraseña';

  @override
  String get authResetUpdating => 'Actualizando contraseña...';

  @override
  String get authResetButton => 'Restablecer Contraseña';

  @override
  String get authResetRemembered => '¿Recordaste tu clave? ';

  @override
  String get authResetSuccessBadge => 'CAMBIO CONFIRMADO';

  @override
  String get authResetSuccessTitle => '¡Contraseña actualizada!';

  @override
  String get authResetSuccessSubtitle =>
      'La contraseña de tu cuenta PyrosFit ha sido cambiada exitosamente. Ya puedes iniciar sesión con tu nueva clave de acceso.';

  @override
  String get authResetInvalidBadge => 'ENLACE NO VÁLIDO';

  @override
  String get authResetInvalidTitle => 'Enlace no válido o expirado';

  @override
  String get authResetInvalidDefault =>
      'El enlace para restablecer tu contraseña ha caducado (vigencia de 2 horas) o ya fue utilizado anteriormente.';

  @override
  String get authResetRequestNewLink => 'Solicitar nuevo enlace';

  @override
  String get authConfirmHeader => 'ACTIVACIÓN DE CUENTA';

  @override
  String get authConfirmMissingToken =>
      'El enlace no contiene el token o código de activación requerido.';

  @override
  String get authConfirmExpiredDefault =>
      'El enlace de activación ha expirado o ya ha sido utilizado.';

  @override
  String get authConfirmValidatingTitle => 'Validando tu cuenta...';

  @override
  String get authConfirmValidatingSubtitle =>
      'Estamos verificando tu enlace de activación en nuestros servidores. Solo tomará unos segundos.';

  @override
  String get authConfirmProcessing => 'Procesando confirmación segura';

  @override
  String get authConfirmSuccessBadge => 'Cuenta Verificada';

  @override
  String get authConfirmSuccessTitle => '¡Tu cuenta ha sido validada!';

  @override
  String get authConfirmSuccessSubtitle =>
      'Tu dirección de correo ha sido confirmada con éxito. Ya puedes iniciar sesión con tus credenciales y acceder a tus entrenamientos.';

  @override
  String get authConfirmErrorBadge => 'Enlace No Válido';

  @override
  String get authConfirmErrorDefault24h =>
      'El enlace de activación ha caducado (límite de 24 horas) o ya ha sido utilizado para validar tu cuenta.';

  @override
  String get authConfirmGoToLogin => 'Ir al Inicio de Sesión';

  @override
  String get authConfirmCreateNewAccount => 'Crear una nueva cuenta';

  @override
  String get homeTooltipWhatsNew => 'Novedades de la versión';

  @override
  String get homeTooltipTour => 'Ver tour interactivo';

  @override
  String get homeMenuProfile => 'Mi Perfil';

  @override
  String get homeMenuReleaseNotes => 'Historial de Novedades';

  @override
  String get dashboardGreeting => '¡Hola,';

  @override
  String get dashboardRestDay => 'Descanso';

  @override
  String get dashboardTourStreakTitle => 'Tu Racha y Escudos';

  @override
  String get dashboardTourStreakDesc =>
      'Lleva la cuenta de tus días consecutivos entrenando, tu récord de peso y usa tus Escudos de Hielo para proteger tu racha si descansas.';

  @override
  String get dashboardTourRoutineTitle => 'Rutina del Día';

  @override
  String get dashboardTourRoutineDesc =>
      'Pulsa aquí para ingresar directamente a tu sesión de hoy, marcar tus repeticiones y registrar tus récords personales.';

  @override
  String get dashboardTourActivityTitle => 'Historial de Entrenamientos';

  @override
  String get dashboardTourActivityDesc =>
      'Revisa tus sesiones completadas previamente y comprueba tu constancia en el gimnasio semana a semana.';

  @override
  String get dashboardRoutineCompleted => 'Rutina completada ✅';

  @override
  String get dashboardCompleteTodayRoutine => 'Completar Rutina de Hoy 💪';

  @override
  String get dashboardRecentActivity => 'ACTIVIDAD RECIENTE';

  @override
  String get dashboardNoRecentActivity => 'No existen actividades recientes';

  @override
  String get dashboardThisWeek => 'ESTA SEMANA';

  @override
  String get dashboardPlan => 'Plan';

  @override
  String get dashboardShieldActivated =>
      '¡Escudo de Hielo activado! Tu racha está protegida ante inactividad 🛡️❄️';

  @override
  String get dashboardShieldError =>
      'No se pudo usar el escudo de hielo. Intenta nuevamente.';

  @override
  String get streakMaxWeight => 'Peso Máx';

  @override
  String get streakIceShieldsTitle => 'Escudos de Hielo 🛡️';

  @override
  String get streakIceShieldsDialogTitle => 'Escudos de Hielo 🛡️❄️';

  @override
  String get streakIceShieldsHas =>
      'Protegen tu racha ante un día de inactividad';

  @override
  String get streakIceShieldsNone =>
      'No tienes escudos disponibles en este momento';

  @override
  String streakIceShieldsAvail(int count) {
    return '$count disp.';
  }

  @override
  String streakDaysToNextTier(int days, String label, int percent) {
    return '$days días para $label · $percent%';
  }

  @override
  String streakMaxTier(String label) {
    return 'Nivel máximo: $label 🔥';
  }

  @override
  String get streakTodayFocusPrefix => 'Hoy te toca ';

  @override
  String streakTodayExercisesCount(int count) {
    return ' · $count ejercicios.';
  }

  @override
  String get streakDaysInARow => 'Días Seguidos';

  @override
  String streakCelebrationTitle(int streak) {
    return '¡Racha Incrementada a $streak días! 🔥';
  }

  @override
  String streakCelebrationSubtitle(String name) {
    return 'Sigues encendido, $name. Mantén el fuego mañana también.';
  }

  @override
  String get streakCelebrationButton => '¡Vamos!';

  @override
  String get streakShieldHavePrefix => 'Tienes ';

  @override
  String streakShieldAvailableCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count escudos disponibles',
      one: '1 escudo disponible',
    );
    return '$_temp0';
  }

  @override
  String get streakShieldMiddle => '. Al activar un escudo, tu racha de ';

  @override
  String streakShieldDaysCount(int streak) {
    return '$streak días';
  }

  @override
  String get streakShieldSuffix =>
      ' no se romperá si hoy o mañana no puedes entrenar.';

  @override
  String get streakShieldEmptyDesc =>
      'No te quedan escudos disponibles. Sigue entrenando y alcanzando nuevos hitos de racha para desbloquear más escudos.';

  @override
  String get streakActivateShieldButton => 'Activar Escudo 🛡️';

  @override
  String get coachPanelTag => 'COACH PANEL';

  @override
  String get coachRadarTitle => 'Radar de Riesgo de Abandono';

  @override
  String get coachRadarSubtitle =>
      'Detecta alumnos en riesgo de abandono antes de perderlos.';

  @override
  String get coachTourLibraryTitle => 'Biblioteca Técnica y Videos';

  @override
  String get coachTourLibraryDesc =>
      'Administra tu catálogo de ejercicios, técnicas, grupos musculares y videos demostrativos para tus alumnos.';

  @override
  String get coachLibraryTag => 'BIBLIOTECA TÉCNICA';

  @override
  String get coachLibraryTitle => 'Ejercicios y Videos';

  @override
  String get coachLibrarySubtitle =>
      'Gestiona técnica, grupos musculares y videos R2/YouTube';

  @override
  String get coachTourKpisTitle => 'Métricas Clave del Equipo';

  @override
  String get coachTourKpisDesc =>
      'Monitorea en tiempo real tus alumnos activos en seguimiento, el promedio de racha de días entrenados y los atletas en riesgo alto.';

  @override
  String get coachKpiStudents => 'ALUMNOS';

  @override
  String get coachKpiStudentsHint => 'en seguimiento';

  @override
  String get coachKpiAvgStreak => 'RACHA PROM.';

  @override
  String get coachKpiAvgStreakHint => 'días por alumno';

  @override
  String get coachKpiHighRisk => 'RIESGO ALTO';

  @override
  String get coachKpiHighRiskHint => 'requieren contacto';

  @override
  String get coachTourRadarTitle => 'Radar de Retención y Riesgo';

  @override
  String get coachTourRadarDesc =>
      'Detecta a tiempo los alumnos que están por perder su racha o llevan días inactivos para motivarlos y retenerlos antes de que abandonen.';

  @override
  String get coachSearchStudentHint => 'Buscar alumno...';

  @override
  String get coachFilterAll => 'Todos';

  @override
  String get coachFilterHigh => '🔴 Alto Riesgo';

  @override
  String get coachFilterMedium => '🟡 Medio Riesgo';

  @override
  String get coachFilterLow => '🟢 Normal';

  @override
  String get coachNoSearchResults => 'Sin resultados para esta búsqueda.';

  @override
  String get coachRiskHighBadge => '🔴 Riesgo Alto';

  @override
  String get coachRiskMediumBadge => '🟡 Riesgo Medio';

  @override
  String get coachRiskLowBadge => '🟢 Normal';

  @override
  String coachStreakDays(int streak) {
    return '$streak días racha';
  }

  @override
  String get coachInactivity => 'Inactividad';

  @override
  String get coachContactButton => 'Contactar';

  @override
  String get coachInvalidStudentId => 'ID de estudiante no válido';

  @override
  String get coachDefaultCoachName => 'Tu Coach';

  @override
  String get coachMotivationSendError =>
      'No se pudo enviar el mensaje motivacional. Intenta nuevamente.';

  @override
  String coachMotivationTransmitError(String error) {
    return 'Error al transmitir el mensaje: $error';
  }

  @override
  String coachMotivationDefaultMessage(String firstName, int days) {
    return '¡Hola $firstName! Notamos que hace $days días que no entrenas. ¿Coordinamos tu próxima sesión? 💪🔥';
  }

  @override
  String get coachMotivationSentTitle => '¡Mensaje enviado!';

  @override
  String get coachMotivationSentSubtitle =>
      'Notificación enviada al alumno exitosamente.';

  @override
  String get coachMotivationDialogTitle => 'Mensaje de motivación';

  @override
  String coachMotivationDialogSubtitle(String name, String lastWorkout) {
    return 'Enviar a $name · $lastWorkout';
  }
}

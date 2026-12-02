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

  @override
  String get commonSeeMore => 'Ver más';

  @override
  String get commonSeeLess => 'Ver menos';

  @override
  String get commonDays => 'días';

  @override
  String get commonOptional => '(opcional)';

  @override
  String get streakTierSpark => 'Chispa de Esparta';

  @override
  String get streakTierOlympic => 'Llama Olímpica';

  @override
  String get streakTierHephaestus => 'Forja de Hefesto';

  @override
  String get streakTierPhoenix => 'Furia del Fénix';

  @override
  String get streakTierTitans => 'Fuego de los Titanes';

  @override
  String get exercisesTitle => 'Ejercicios y Videos';

  @override
  String get exercisesTourTooltip => 'Ver tour de ejercicios';

  @override
  String get exercisesNewTooltip => 'Nuevo ejercicio';

  @override
  String get exercisesTourCreateTitle => 'Crear Ejercicio';

  @override
  String get exercisesTourCreateDesc =>
      'Toca aquí para registrar nuevos ejercicios personalizados con demostración técnica en video.';

  @override
  String get exercisesTourKpisTitle => 'Catálogo de Ejercicios';

  @override
  String get exercisesTourKpisDesc =>
      'Consulta cuántos ejercicios tienes registrados en total y cuántos cuentan con video demostrativo.';

  @override
  String get exercisesKpiTotal => 'Total';

  @override
  String get exercisesKpiWithVideo => 'Con Video';

  @override
  String get exercisesKpiWithoutVideo => 'Sin Video';

  @override
  String get exercisesTourSearchTitle => 'Buscador Inteligente';

  @override
  String get exercisesTourSearchDesc =>
      'Encuentra cualquier ejercicio al instante buscando por su nombre, técnica o músculo involucrado.';

  @override
  String get exercisesSearchHint => 'Buscar ejercicio, técnica o músculo...';

  @override
  String get exercisesTourFiltersTitle => 'Filtros por Músculo';

  @override
  String get exercisesTourFiltersDesc =>
      'Aísla ejercicios por grupo muscular (Pecho, Espalda, Pierna...) o activa el toggle para ver solo los que tienen video.';

  @override
  String get exercisesOnlyVideo => 'Solo con video';

  @override
  String get exercisesEmptyTitle => 'No se encontraron ejercicios';

  @override
  String get exercisesEmptySubtitle =>
      'Prueba cambiando el filtro o registra un nuevo ejercicio técnico.';

  @override
  String get exercisesCreateNewButton => 'Crear nuevo ejercicio';

  @override
  String get exercisesDeleteDialogTitle => 'Eliminar ejercicio';

  @override
  String exercisesDeleteDialogMessage(String name) {
    return '¿Estás seguro de que deseas eliminar \"$name\"? Esta acción no se puede deshacer.';
  }

  @override
  String get exercisesDeleteSuccess => 'Ejercicio eliminado correctamente';

  @override
  String get exercisesDeleteError =>
      'No se pudo eliminar el ejercicio (puede estar asignado a una rutina activa)';

  @override
  String get exerciseBadgeCustom => 'Personalizado';

  @override
  String get exerciseBadgeBaseLibrary => 'Biblioteca base';

  @override
  String get exerciseNoDescription => 'Sin descripción técnica registrada.';

  @override
  String get exerciseWatchVideo => 'Ver video';

  @override
  String get exerciseEditTooltip => 'Editar ejercicio';

  @override
  String get exerciseDeleteTooltip => 'Eliminar ejercicio';

  @override
  String get exerciseReadOnly => 'Solo lectura';

  @override
  String get exerciseFormPickVideoError => 'Error al seleccionar el video';

  @override
  String get exerciseFormAdminOnlyGeneralError =>
      'Solo un administrador puede editar ejercicios generales.';

  @override
  String get exerciseFormUpdatedSuccess => 'Ejercicio actualizado';

  @override
  String get exerciseFormCreatedSuccess => 'Ejercicio creado con éxito';

  @override
  String get exerciseFormSaveServerError =>
      'Error al guardar el ejercicio en el servidor';

  @override
  String exerciseFormErrorWithDetail(String error) {
    return 'Error: $error';
  }

  @override
  String get exerciseFormEditGeneralTitle => 'Editar Ejercicio General';

  @override
  String get exerciseFormEditTitle => 'Editar Ejercicio';

  @override
  String get exerciseFormNewTitle => 'Nuevo Ejercicio';

  @override
  String get exerciseFormEditGeneralSubtitle =>
      'Actualiza los datos y el video demostrativo de este ejercicio general visible para todos los entrenadores.';

  @override
  String get exerciseFormDefaultSubtitle =>
      'Registra el ejercicio y añade un video demostrativo para tus alumnos.';

  @override
  String get exerciseFormNameLabel => 'Nombre del Ejercicio *';

  @override
  String get exerciseFormNameRequired => 'El nombre es requerido';

  @override
  String get exerciseFormMuscleGroupLabel => 'Grupo Muscular';

  @override
  String get exerciseFormDemoVideoLabel => 'Video Demostrativo';

  @override
  String get exerciseFormUploadVideoTab => 'Subir Video';

  @override
  String get exerciseFormKeepCurrentVideo => 'Conservar video actual';

  @override
  String get exerciseFormPickFromGallery => 'Seleccionar video de la galería';

  @override
  String get exerciseFormSupportedFormats =>
      'Formatos soportados: MP4, MOV, WEBM (hasta 50MB)';

  @override
  String get exerciseFormChangeVideo => 'Cambiar';

  @override
  String get exerciseFormChooseVideo => 'Elegir';

  @override
  String get exerciseFormUploadingFallback => 'Subiendo a Cloudflare R2...';

  @override
  String get exerciseUploadStatusRequesting =>
      'Solicitando acceso a Cloudflare R2...';

  @override
  String get exerciseUploadStatusUploading =>
      'Subiendo video a Cloudflare R2...';

  @override
  String get exerciseUploadStatusSuccess => '¡Video subido con éxito!';

  @override
  String get exerciseUploadStatusError => 'Error al subir video';

  @override
  String get exerciseFormYoutubeLabel => 'Enlace de YouTube';

  @override
  String get exerciseFormDescLabel => 'Descripción / Técnica recomendada';

  @override
  String get exerciseFormDescHint =>
      'Explica la postura, respiración o consejos...';

  @override
  String get exerciseFormPublishGeneralTitle =>
      'Publicar como ejercicio general';

  @override
  String get exerciseFormPublishGeneralSubtitle =>
      'Visible para todos los entrenadores';

  @override
  String get exerciseFormSaveChanges => 'Guardar Cambios';

  @override
  String get exerciseFormCreateButton => 'Crear Ejercicio';

  @override
  String get exerciseVideoNoSource =>
      'No hay enlace ni archivo de video disponible para este ejercicio.';

  @override
  String exerciseVideoYoutubeError(String error) {
    return 'Error al cargar el reproductor de YouTube: $error';
  }

  @override
  String get exerciseVideoPlaybackError =>
      'No se pudo reproducir el video. Verifica tu conexión a internet o el formato del archivo.';

  @override
  String get exerciseVideoWatchOnYoutube => 'Ver directamente en YouTube';

  @override
  String get exerciseVideoTechniqueTitle => 'Técnica y ejecución';

  @override
  String get exerciseVideoCopyLink => 'Copiar enlace del video';

  @override
  String get exerciseVideoLinkCopied => 'Enlace copiado al portapapeles';

  @override
  String get exerciseVideoLoadingPlayer => 'Cargando reproductor de video...';

  @override
  String get exerciseVideoOpenYoutube => 'Abrir en YouTube';

  @override
  String get exerciseVideoUnavailable => 'Video no disponible';

  @override
  String get exerciseVideoBadgeNoVideo => 'Sin video';

  @override
  String get exerciseVideoBadgeHd => 'Video HD';

  @override
  String get exerciseVideoSelectorTitle => 'VIDEO DEMOSTRATIVO';

  @override
  String get exerciseVideoSelectorWebLinkTab => 'Enlace Web';

  @override
  String get exerciseVideoSelectorUrlHint =>
      'https://youtube.com/watch?v=... o enlace .mp4';

  @override
  String get exerciseVideoSelectorYoutubeDetected => 'YouTube Detectado';

  @override
  String get exerciseVideoSelectorDirectCompatible =>
      'Video directo compatible (.mp4 / .mov / .webm)';

  @override
  String get exerciseVideoSelectorTapToSelect =>
      'Toca para seleccionar video de tu dispositivo';

  @override
  String get exerciseVideoSelectorSupportedMax =>
      'Formatos admitidos: MP4, MOV, WEBM (máx. 50MB)';

  @override
  String get exerciseVideoSelectorReadyR2 => 'Listo para subir a Cloudflare R2';

  @override
  String get exerciseVideoSelectorRemoveTooltip => 'Quitar video';

  @override
  String exerciseVideoSelectorUploadingPct(String percent) {
    return 'Subiendo video: $percent%';
  }

  @override
  String get exerciseVideoSelectorTooLarge =>
      'El archivo supera los 50MB permitidos. Selecciona uno más liviano o usa YouTube.';

  @override
  String get exerciseVideoSelectorInvalidFormat =>
      'Formato no admitido (solo .mp4, .mov, .webm).';

  @override
  String exerciseVideoSelectorPickError(String error) {
    return 'Error al seleccionar video: $error';
  }

  @override
  String get quickExerciseTitle => 'Crear ejercicio rápido';

  @override
  String get quickExerciseSubtitle =>
      'Crea un ejercicio nuevo para asignarlo de inmediato a este cliente.';

  @override
  String get quickExerciseMuscleGroupLabel => 'GRUPO MUSCULAR';

  @override
  String get quickExerciseNameLabel => 'NOMBRE DEL EJERCICIO';

  @override
  String get quickExerciseNameHint => 'Ej. Press inclinado con mancuernas';

  @override
  String get quickExerciseNameRequired => 'Ingresa un nombre para el ejercicio';

  @override
  String get quickExerciseDescLabel => 'DESCRIPCIÓN (OPCIONAL)';

  @override
  String get quickExerciseDescHint => 'Instrucciones o notas del ejercicio';

  @override
  String get quickExerciseSelectMuscleError => 'Selecciona un grupo muscular';

  @override
  String get quickExerciseCreateError =>
      'No se pudo crear el ejercicio. Intenta de nuevo.';

  @override
  String quickExerciseCreateErrorDetail(String error) {
    return 'Error al crear ejercicio: $error';
  }

  @override
  String get quickExerciseSaveButton => 'Guardar ejercicio';

  @override
  String get rankingTitle => 'PODIO & RANKING';

  @override
  String get rankingTourTooltip => 'Ver tour de ranking';

  @override
  String get rankingSubtitleIndependent =>
      'Escala posiciones en la clasificación global de atletas PyrosFit.';

  @override
  String get rankingSubtitleTeam =>
      'Compite con tu equipo y escala en la clasificación global de PyrosFit.';

  @override
  String get rankingScopeTeam => 'Tu Coach / Equipo';

  @override
  String get rankingScopeGlobal => 'Global PyrosFit';

  @override
  String get rankingCoachLabelTeam => 'Tu Equipo';

  @override
  String get rankingCoachLabelGlobal => 'Global';

  @override
  String get rankingTourMetricsTitle => 'Métricas de Competición';

  @override
  String get rankingTourMetricsDesc =>
      'Compara tu rendimiento por Racha de días activos, Puntos o Récord histórico, y ajusta el período de evaluación.';

  @override
  String get rankingMetricCurrentStreak => 'Racha actual';

  @override
  String get rankingMetricPoints => 'Puntos';

  @override
  String get rankingMetricLongestStreak => 'Récord histórico';

  @override
  String get rankingPeriodWeek => 'Semana';

  @override
  String get rankingPeriodMonth => 'Mes';

  @override
  String get rankingPeriodSeason => 'Temporada';

  @override
  String get rankingTourPodiumTitle => 'Podio de Atletas';

  @override
  String get rankingTourPodiumDesc =>
      'Los 3 atletas más constantes lideran el podio con insignias y coronas de honor.';

  @override
  String get rankingTourMyPositionTitle => 'Tu Posición Actual';

  @override
  String get rankingTourMyPositionDesc =>
      'Aquí ves tu posición exacta en la tabla, tus puntos y la diferencia para escalar al siguiente puesto.';

  @override
  String get rankingEmptySearch =>
      'No se encontraron alumnos en esta clasificación.';

  @override
  String rankingPodiumHeader(String period) {
    return 'PODIO · $period';
  }

  @override
  String get rankingYourRank => 'TU PUESTO';

  @override
  String rankingGapToReach(String value, String unit, String name) {
    return '$value $unit para alcanzar a $name';
  }

  @override
  String get rankingOnTop => '¡Estás en la cima! Defiende tu puesto.';

  @override
  String get rankingYouBadge => 'TÚ';

  @override
  String rankingDefaultStudentName(int id) {
    return 'Alumno #$id';
  }

  @override
  String get commonGenericRetryError =>
      'Ocurrió un error, por favor intenta de nuevo.';

  @override
  String get commonTodayUpper => 'HOY';

  @override
  String get commonDone => 'Hecho';

  @override
  String get commonCompleted => 'Completado';

  @override
  String get commonCopy => 'Copiar';

  @override
  String get commonDuplicate => 'Duplicar';

  @override
  String get commonPlay => 'Reproducir';

  @override
  String get restTimerReady => '¡LISTO!';

  @override
  String get restTimerPaused => 'PAUSADO';

  @override
  String get restTimerRest => 'DESCANSO';

  @override
  String get restInputDefaultLabel => 'Descanso';

  @override
  String get restInputFixedLabel => 'Descanso (Fijo)';

  @override
  String get restInputPresetsTitle => 'Tiempos de descanso sugeridos';

  @override
  String get restInputHint => 'Ej. 90s, 1:30';

  @override
  String get restInputPresetsTooltip => 'Sugerencias de descanso';

  @override
  String inputEquivalentTo(String value) {
    return 'Equivale a: $value';
  }

  @override
  String get weightInputDefaultLabel => 'Peso';

  @override
  String get weightInputPresetsTitle => 'Pesos comunes sugeridos';

  @override
  String get weightInputPresetsTooltip => 'Pesos sugeridos';

  @override
  String get weightInputHintLbs => 'Ej. 45';

  @override
  String get weightInputHintKg => 'Ej. 20';

  @override
  String get weeklyRoutineTourNavTitle => 'Navegación Semanal';

  @override
  String get weeklyRoutineTourNavDesc =>
      'Usa las flechas para explorar tus rutinas de semanas anteriores o consultar la planificación de las próximas semanas.';

  @override
  String get weeklyRoutineThisWeek => 'Esta Semana';

  @override
  String weeklyRoutineWeekOf(String date) {
    return 'Semana del $date';
  }

  @override
  String get weeklyRoutineTourTooltip => 'Ver tour de rutina semanal';

  @override
  String get weeklyRoutineTourProgramTitle => 'Tu Plan de Entrenamiento';

  @override
  String get weeklyRoutineTourProgramDesc =>
      'Aquí se organiza tu rutina dividida por días. Puedes tocar cualquier día para registrar tus ejercicios.';

  @override
  String get weeklyRoutineProgramTag => 'TU PROGRAMA';

  @override
  String get weeklyRoutineTitle => 'Rutina semanal';

  @override
  String get weeklyRoutineSubtitle =>
      'Pulsa cualquier día para ver los ejercicios, registrar tu sesión y consultar el historial.';

  @override
  String get weeklyRoutineTourGridTitle => 'Días de Rutina y Músculos';

  @override
  String get weeklyRoutineTourGridDesc =>
      'Cada tarjeta indica el grupo muscular trabajado (ej. Pecho, Pierna o Descanso) y el check verde cuando completas la sesión.';

  @override
  String weeklyRoutineExercisesShort(int count) {
    return '$count ej.';
  }

  @override
  String get dailyRoutineBackToWeek => 'Volver a la semana';

  @override
  String get dailyRoutineRestFinished =>
      '¡Descanso completado! Listo para continuar con tu siguiente serie 🔥';

  @override
  String dailyRoutineExercisesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ejercicios',
      one: '1 ejercicio',
    );
    return '$_temp0';
  }

  @override
  String get dailyRoutineAddExercise => 'Agregar ejercicio';

  @override
  String get dailyRoutineAddExerciseToday => 'Agregar ejercicio a este día';

  @override
  String get dailyRoutineRestMessage =>
      'Recuperarse es parte del entrenamiento. Hidrátate, duerme bien y mueve el cuerpo con calma.';

  @override
  String dailyRoutineSupersetHeader(String tag) {
    return 'SERIE COMBINADA #$tag';
  }

  @override
  String get dailyRoutineSupersetSubtitle =>
      'Realiza 1 set de cada ejercicio antes de descansar';

  @override
  String get dailyRoutineSupersetSingleRest => 'Descanso único al final';

  @override
  String get dailyRoutineAllCompleted =>
      '¡Rutina completada! Has completado todos los ejercicios del día. Racha y progreso actualizados 🔥';

  @override
  String get dailyRoutineExerciseCompleted =>
      '¡Ejercicio completado! Progreso guardado 💪';

  @override
  String get dailyRoutineExerciseCompleteError => 'Error al terminar ejercicio';

  @override
  String dailyRoutineSupersetBadge(String tag, int order, int total) {
    return 'Serie Combinada #$tag • Ejercicio $order de $total';
  }

  @override
  String get dailyRoutineSupersetFirst => '1° en la combinación';

  @override
  String get dailyRoutineSupersetLast => 'Cierre de ronda (Activa descanso)';

  @override
  String dailyRoutineSetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count series',
      one: '1 serie',
    );
    return '$_temp0';
  }

  @override
  String dailyRoutineWatchTechnique(String name) {
    return 'Ver técnica de $name';
  }

  @override
  String get dailyRoutineLockPrevSet =>
      'Completa tu serie anterior en este ejercicio';

  @override
  String dailyRoutineLockPriorExercise(int setNumber, String exerciseName) {
    return 'Completa primero el Set #$setNumber de $exerciseName';
  }

  @override
  String dailyRoutineLockPrevRound(String exerciseName, int setNumber) {
    return 'Completa la ronda anterior en $exerciseName antes de iniciar el Set #$setNumber';
  }

  @override
  String get dailyRoutineLockStandard =>
      'Completa la serie anterior antes de continuar';

  @override
  String dailyRoutineTimerCombinedLabel(String round) {
    return 'Descanso Combinado • Ronda #$round';
  }

  @override
  String dailyRoutineTimerSetLabel(String name, String setNumber) {
    return '$name • Serie #$setNumber';
  }

  @override
  String dailyRoutineSupersetNextNamed(String name, String orderLabel) {
    return '¡Set completado! Pasa directo a $name ($orderLabel) sin descanso ⚡';
  }

  @override
  String dailyRoutineSupersetExerciseOrder(int order) {
    return 'Ejercicio #$order';
  }

  @override
  String get dailyRoutineSupersetNextWord => 'siguiente';

  @override
  String get dailyRoutineSupersetNextGeneric =>
      '¡Set completado! Pasa directo al siguiente ejercicio de la combinación ⚡';

  @override
  String dailyRoutineSupersetRoundDone(int seconds) {
    return '¡Ronda combinada completada! Iniciando descanso de ${seconds}s 🔥';
  }

  @override
  String get dailyRoutineSetUpdateError => 'Error al actualizar la serie';

  @override
  String get dailyRoutineNotesHeader => 'NOTAS (Opcional)';

  @override
  String get dailyRoutineNotesHint => '¿Cómo se sintió el peso?';

  @override
  String get dailyRoutineRestInProgress => 'Descanso en curso...';

  @override
  String get dailyRoutineFinishExercise => 'Terminar Ejercicio';

  @override
  String dailyRoutineSetNumber(int number) {
    return 'Serie #$number';
  }

  @override
  String get dailyRoutineSetLockedTooltip =>
      'Bloqueada hasta completar la serie anterior';

  @override
  String get dailyRoutineSetDirect => 'Directo';

  @override
  String dailyRoutineSetSingleRest(int seconds) {
    return 'Único: ${seconds}s';
  }

  @override
  String get dailyRoutineSetTarget => 'Objetivo:';

  @override
  String get dailyRoutineSetRepsAchieved => 'Reps logradas';

  @override
  String get dailyRoutineSetWeightAchieved => 'Peso logrado (kg)';

  @override
  String get dailyRoutineSetMustCompletePrev =>
      'Debes completar la serie anterior antes de continuar';

  @override
  String get dailyRoutineSetRestRunningToast =>
      'Descanso en curso. Espera a que el cronómetro termine o ciérralo.';

  @override
  String get routineDraftCleared =>
      'Borrador limpiado: Se han restablecido los campos del ejercicio';

  @override
  String routineSetCopiedToast(String reps, String weight) {
    return 'Serie copiada: $reps reps • $weight';
  }

  @override
  String get routineSetDuplicatedToast =>
      'Serie duplicada: Se añadió una copia arriba';

  @override
  String get routineSetPastedToast =>
      'Serie pegada: Se añadió la serie copiada arriba';

  @override
  String get routineSelectExerciseError =>
      'Selecciona un ejercicio para agregar';

  @override
  String get routineAddExerciseError =>
      'No se pudo agregar el ejercicio a la rutina.';

  @override
  String get routineAddExerciseTitle => 'AGREGAR EJERCICIO';

  @override
  String get routineExerciseLabel => 'EJERCICIO';

  @override
  String get routineSelectExerciseHint => 'Selecciona un ejercicio';

  @override
  String get routineCreateExerciseLink =>
      '¿No encuentras el ejercicio? Crear nuevo';

  @override
  String get routineSupersetQuestion => '¿Es una Serie Combinada (Superserie)?';

  @override
  String get routineSupersetDesc =>
      'Ejecuta este ejercicio junto a otros en la misma ronda sin descanso intermedio.';

  @override
  String get routineSupersetSelectBlock => 'SELECCIONA EL BLOQUE COMBINADO';

  @override
  String routineSupersetChip(String tag, int count) {
    return 'Serie #$tag ($count ejerc.)';
  }

  @override
  String routineSupersetNewChip(String tag) {
    return '+ Nueva Serie (#$tag)';
  }

  @override
  String routineSupersetOrderBadge(String tag, int order) {
    return '#$tag • Ejercicio #$order';
  }

  @override
  String routineSupersetLinkedTitle(String tag) {
    return 'Vinculado a Serie #$tag existente';
  }

  @override
  String routineSupersetLinkedDesc(String name, String rest) {
    return 'Descanso sincronizado con el 1er ejercicio ($name): ${rest}s';
  }

  @override
  String get routineSupersetFirstExFallback => 'Ejercicio #1';

  @override
  String routineSupersetSingleRestTitle(String tag) {
    return 'Descanso Único para Serie #$tag';
  }

  @override
  String get routineSupersetCombinedRestLabel =>
      'Descanso único de la ronda combinada';

  @override
  String routineSetsHeader(int count) {
    return 'SERIES ($count)';
  }

  @override
  String get routineAddSetTop => 'Agregar serie (arriba)';

  @override
  String routinePasteSetButton(String reps, String weight) {
    return 'Pegar serie ($reps reps • $weight)';
  }

  @override
  String get routineDeleteSetTooltip => 'Eliminar serie';

  @override
  String get routineNotesInstructionsLabel =>
      'Notas / Instrucciones (opcional)';

  @override
  String get routineNotesInstructionsHint =>
      'Ej. Controlar la bajada en 3 segundos';

  @override
  String get routineClearFields => 'Limpiar campos';

  @override
  String get routineSavingExercise => 'Guardando ejercicio...';

  @override
  String get routineAddExerciseSubmit => 'Agregar Ejercicio a Rutina';

  @override
  String get clinicalNotRecorded => 'No registrado';

  @override
  String get clinicalNotRecordedFem => 'No registrada';

  @override
  String get clinicalNotSpecified => 'No especificado';

  @override
  String get clinicalNotSpecifiedFem => 'No especificada';

  @override
  String clinicalAgeYears(int age) {
    return '$age años';
  }

  @override
  String get bmiUnderweight => 'Bajo peso';

  @override
  String get bmiNormal => 'Normal';

  @override
  String get bmiOverweight => 'Sobrepeso';

  @override
  String get bmiObesity => 'Obesidad';

  @override
  String get activitySedentary => 'Sedentario (Poco o ningún ejercicio)';

  @override
  String get activityLight => 'Ligero (1-3 días/semana)';

  @override
  String get activityModerate => 'Moderado (3-5 días/semana)';

  @override
  String get activityVeryActive => 'Muy Activo (6-7 días/semana)';

  @override
  String get activityExtraActive => 'Atleta / Intenso (Doble sesión)';

  @override
  String get expWithExperience => 'Con experiencia previa';

  @override
  String get expBeginner => 'Principiante';

  @override
  String get expBeginnerDetail => 'Principiante (< 6 meses)';

  @override
  String get expNoviceDetail => 'Novato (6m - 1 año)';

  @override
  String get expIntermediateDetail => 'Intermedio (1 - 3 años)';

  @override
  String get expAdvancedDetail => 'Avanzado (> 3 años)';

  @override
  String get clinicalLoading => 'Cargando ficha clínica y antropométrica…';

  @override
  String get clinicalCardTitle => 'FICHA CLÍNICA & ANTROPOMETRÍA';

  @override
  String get clinicalHealthAlert => 'ALERTA DE SALUD';

  @override
  String clinicalQuickStats(
      String weight, String height, String bmi, String category) {
    return '$weight · $height · IMC $bmi ($category)';
  }

  @override
  String get clinicalMetricsTitle => 'MÉTRICAS ANTROPOMÉTRICAS';

  @override
  String get clinicalMetricWeight => 'PESO';

  @override
  String get clinicalMetricHeight => 'ALTURA';

  @override
  String get clinicalMetricBodyFat => '% GRASA';

  @override
  String get clinicalMetricBmiWho => 'IMC (OMS)';

  @override
  String get clinicalMetricLeanMass => 'MASA MAGRA';

  @override
  String get clinicalMetricFatMass => 'MASA GRASA';

  @override
  String get clinicalMetricBmr => 'METABOLISMO BASAL';

  @override
  String get clinicalMetricTdee => 'GASTO DIARIO (TDEE)';

  @override
  String get clinicalSportsProfileTitle => 'PERFIL DEPORTIVO';

  @override
  String get clinicalMainGoal => 'Objetivo Principal:';

  @override
  String get clinicalActivityLevel => 'Nivel de Actividad:';

  @override
  String get clinicalFitnessExperience => 'Experiencia Fitness:';

  @override
  String get clinicalMedicalSectionTitle => 'CONDICIONES MÉDICAS & SEGURIDAD';

  @override
  String get clinicalDiagnosedCondition => 'Condición Médica Diagnosticada:';

  @override
  String get clinicalRegisteredAllergies => 'Alergias Registradas:';

  @override
  String get clinicalStudentNotes => 'Notas Generales del Alumno:';

  @override
  String get clientsLoadError =>
      'Ocurrió un error al cargar la lista de clientes.';

  @override
  String get clientsCreateExerciseError =>
      'Ocurrió un error al crear el ejercicio.';

  @override
  String get clientsSubtitle =>
      'Busca un cliente y entra a su rutina para revisarla o ajustarla.';

  @override
  String get clientsTourSearchTitle => 'Buscador de Alumnos';

  @override
  String get clientsTourSearchDesc =>
      'Filtra rápidamente a tus alumnos por nombre, condición física u objetivo para consultar sus fichas.';

  @override
  String get clientsSearchHint => 'Buscar por nombre u objetivo...';

  @override
  String get clientsEmpty => 'No se encontraron clientes.';

  @override
  String get clientsTourListTitle => 'Gestión y Agendas';

  @override
  String get clientsTourListDesc =>
      'Selecciona a un alumno para acceder a su agenda diaria de ejercicios, historial clínico y personalización de rutinas.';

  @override
  String get clientsGoalUndefined => 'OBJETIVO NO DEFINIDO';

  @override
  String get clientRoutinesTitle => 'Agenda del Cliente';

  @override
  String get clientRoutinesTourHeaderTitle => 'Ficha del Alumno';

  @override
  String get clientRoutinesTourHeaderDesc =>
      'Consulta los datos del alumno y accede a sus ajustes de métricas corporales y objetivos.';

  @override
  String get clientRoutinesStudentTag => 'ALUMNO';

  @override
  String get clientRoutinesAdjustTooltip =>
      'Ajustar cliente y métricas del alumno';

  @override
  String get clientRoutinesTourClinicalTitle => 'Historial Clínico';

  @override
  String get clientRoutinesTourClinicalDesc =>
      'Revisa patologías, lesiones y alertas de salud antes de prescribir cargas de trabajo.';

  @override
  String get clientRoutinesTourControlsTitle => 'Planificación y Calendario';

  @override
  String get clientRoutinesTourControlsDesc =>
      'Selecciona la fecha en el calendario y crea nuevas rutinas personalizadas para este alumno.';

  @override
  String get clientRoutinesNewButton => 'Nueva Rutina';

  @override
  String get clientRoutinesTourListTitle => 'Ejercicios Programados';

  @override
  String get clientRoutinesTourListDesc =>
      'Visualiza la lista de ejercicios asignados para el día. Podrás editar repeticiones, series o eliminarlos si cambias el plan.';

  @override
  String get clientRoutinesEmptyTitle => 'Sin rutinas programadas';

  @override
  String get clientRoutinesEmptySubtitle =>
      'No hay ejercicios para el día seleccionado.';

  @override
  String get clientRoutinesCreatedSuccess => 'Rutina creada exitosamente';

  @override
  String get clientEditReasonRequired =>
      'Debes ingresar el motivo o justificación del ajuste.';

  @override
  String clientEditSavedSuccess(String name) {
    return 'Se guardaron los cambios de $name';
  }

  @override
  String get clientEditSaveError =>
      'No se pudo guardar el ajuste de racha. Intenta nuevamente.';

  @override
  String get clientEditDefaultGoal => 'Entrenamiento personalizado';

  @override
  String get clientEditBackToRoutines => 'Volver a rutinas';

  @override
  String get clientEditPanelTag => 'PANEL DE EDICIÓN';

  @override
  String get clientEditActivePlanBadge => 'PLAN ACTIVO';

  @override
  String get clientEditMetricsTitle => 'Métricas del alumno';

  @override
  String get clientEditMetricsSubtitle =>
      'Ajusta rachas y escudos para gamificación.';

  @override
  String get clientEditCurrentStreakLabel => 'RACHA ACTUAL';

  @override
  String get clientEditCurrentStreakHint => 'Días activos';

  @override
  String get clientEditLongestStreakLabel => 'RACHA MÁXIMA';

  @override
  String get clientEditLongestStreakHint => 'Récord hist.';

  @override
  String get clientEditShieldsLabel => 'ESCUDOS';

  @override
  String get clientEditShieldsHint => 'Disponibles';

  @override
  String get clientEditReasonLabel => 'RAZÓN DE AJUSTE ';

  @override
  String get clientEditReasonHint =>
      'Escribe el motivo o justificación del ajuste...';

  @override
  String get clientEditReasonHelper =>
      'Obligatorio. Quedará registrado en la auditoría de cambios del alumno.';

  @override
  String get clientEditSaving => 'Guardando...';

  @override
  String get clientEditPreviewTitle => 'VISTA PREVIA';

  @override
  String get clientEditRegisteredReason => 'RAZÓN REGISTRADA';

  @override
  String get routineCardCompletedBadge => 'COMPLETADO';

  @override
  String routineCardSupersetBadge(String tag, int order, int total) {
    return 'Serie Combinada #$tag • $order de $total';
  }

  @override
  String get routineCardClientComment => 'Comentario del cliente:';

  @override
  String routineCardSetsTitle(int count) {
    return 'Series ($count)';
  }

  @override
  String routineCardSetsProgress(int completed, int total) {
    return '$completed de $total completadas';
  }

  @override
  String get routineCardSupersetPartners => 'Ejercicios en esta combinación:';

  @override
  String get routineCardTargetLabel => 'Objetivo';

  @override
  String get routineCardSetDone => 'Hecha';

  @override
  String get routineCardSetPending => 'Pendiente';

  @override
  String routineCardClientDid(String reps, String weight) {
    return 'Cliente realizó: $reps reps • $weight';
  }

  @override
  String get routineCardDeleteTitle => 'Eliminar rutina';

  @override
  String routineCardDeleteConfirm(String name) {
    return '¿Seguro que deseas eliminar \"$name\"?';
  }

  @override
  String get routineFormUpdateTitle => 'Actualizar Rutina';

  @override
  String get routineFormSelectMuscleHint => 'Seleccionar grupo muscular';

  @override
  String routineFormExerciseCreatedSelected(String name) {
    return 'Ejercicio \"$name\" creado y seleccionado';
  }

  @override
  String get routineFormSelectExerciseHint => 'Seleccionar ejercicio';

  @override
  String get routineFormAssignedDateLabel => 'FECHA ASIGNADA';

  @override
  String get routineFormSupersetTitle => 'Serie Combinada (Superserie)';

  @override
  String get routineFormSupersetShortDesc =>
      'Combina ejercicios sin descanso entre ellos.';

  @override
  String get routineFormSupersetIdLabel => 'COMBINACIÓN (IDENTIFICADOR)';

  @override
  String routineFormSupersetJoinOption(String tag, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ejercicios',
      one: '1 ejercicio',
    );
    return 'Unir a Serie #$tag ($_temp0)';
  }

  @override
  String routineFormSupersetNewOption(String tag) {
    return 'Nueva Serie Combinada #$tag';
  }

  @override
  String get routineFormSupersetRestInherited =>
      'DESCANSO DE LA COMBINACIÓN (Heredado de la serie existente)';

  @override
  String get routineFormSupersetRestEnd =>
      'DESCANSO AL TERMINAR LA COMBINACIÓN COMPLETA';

  @override
  String get routineFormSupersetRoundRestLabel => 'Descanso de ronda';

  @override
  String routineFormSupersetJoinInfo(int order, String tag, String rest) {
    return 'Este ejercicio se añadirá como #$order de la combinación #$tag. El descanso será de ${rest}s al completar toda la ronda.';
  }

  @override
  String get routineFormSupersetNewInfo =>
      'Los ejercicios combinados se realizan seguidos sin descanso. El cronómetro de descanso se activará solo al completar el último ejercicio de la ronda.';

  @override
  String get routineFormCoachNotesLabel => 'NOTAS DEL ENTRENADOR';

  @override
  String get routineFormCoachNotesHint => 'Instrucciones o recomendaciones...';

  @override
  String get routineFormSetsTitle => 'SERIES';

  @override
  String get routineFormSetPastedTop => 'Nueva serie pegada arriba';

  @override
  String get routineFormPasteNew => 'Pegar nueva';

  @override
  String get routineFormAddSet => 'Añadir Serie';

  @override
  String routineFormSetIndex(int number) {
    return 'Serie $number';
  }

  @override
  String get routineFormCreateButton => 'Crear Rutina';

  @override
  String get routineFormSelectBothError =>
      'Selecciona grupo muscular y ejercicio';

  @override
  String get routineFormIncompleteSetsError =>
      'Completa todos los campos de las series';

  @override
  String get routineFormUpdatedSuccess => 'Rutina actualizada exitosamente';

  @override
  String get legalDocTitle => 'Documentación Legal';

  @override
  String get legalOfficialBadge => 'DOCUMENTACIÓN OFICIAL';

  @override
  String get legalEffectiveDateLabel => 'Vigencia: Agosto 2026';

  @override
  String get legalEffectiveDateFull => 'Vigencia: Agosto de 2026';

  @override
  String get legalHeaderTitle => 'Términos, Privacidad & Exención Médica';

  @override
  String get legalHeaderSubtitle =>
      'Regulaciones de acceso, deberes de usuario, exención de responsabilidad de salud y protección de datos para nuestra comunidad Gente Fit.';

  @override
  String get legalTabTerms => '1. Términos de Uso';

  @override
  String get legalTabPrivacyFull => '2. Política de Privacidad';

  @override
  String get legalTabPrivacyShort => '2. Privacidad';

  @override
  String get legalDialogIntroTerms =>
      'Bienvenido a PYROSFIT. Estos Términos y Condiciones regulan el acceso y uso de nuestra aplicación móvil para nuestra comunidad de Gente Fit.';

  @override
  String get legalDialogIntroPrivacy =>
      'En PYROSFIT, valoramos profundamente la privacidad de nuestra comunidad. Esta política describe cómo recopilamos, usamos y protegemos tu información.';

  @override
  String get legalFullPageButton => 'Página completa';

  @override
  String get legalAcceptButton => 'Aceptar';

  @override
  String get legalSupportCardTitle => '¿Dudas o consultas legales?';

  @override
  String legalSupportCardEmail(String email) {
    return 'Escríbenos a $email';
  }

  @override
  String legalFooterCopyright(int year) {
    return '© $year PyrosFit by GeekSolutions. Todos los derechos reservados.';
  }

  @override
  String get legalMedicalTitle => '1.3 Exención de Responsabilidad Médica';

  @override
  String get legalMedicalImportantBadge => 'IMPORTANTE';

  @override
  String get legalMedicalNotDoctorsLabel => 'No somos profesionales médicos: ';

  @override
  String get legalMedicalNotDoctorsBody =>
      'El contenido, rutinas y herramientas de PYROSFIT tienen fines informativos y motivacionales. No constituyen asesoramiento médico, diagnóstico o tratamiento.';

  @override
  String get legalMedicalConsultLabel => 'Consulta previa: ';

  @override
  String get legalMedicalConsultBody =>
      'Debes consultar a un médico antes de iniciar programas de entrenamiento o cambios en tu dieta, especialmente si tienes condiciones preexistentes.';

  @override
  String get legalMedicalUserRiskLabel => 'Riesgo del usuario: ';

  @override
  String get legalMedicalUserRiskBody =>
      'La práctica de las rutinas se realiza bajo tu propia cuenta y riesgo. PYROSFIT no asume responsabilidad por lesiones derivadas de los ejercicios.';

  @override
  String get releaseNotesScreenTitle => 'HISTORIAL DE NOVEDADES';

  @override
  String get releaseNotesCurrentBadge => 'ACTUAL';

  @override
  String get releaseNotesWhatsNewHeader => 'NOVEDADES';

  @override
  String get releaseNotesGotItTrain => '¡ENTENDIDO, A ENTRENAR!';

  @override
  String get releaseTypeFeature => 'NUEVO';

  @override
  String get releaseTypeImprovement => 'MEJORA';

  @override
  String get releaseTypeFix => 'CORRECCIÓN';

  @override
  String get releaseTypeUi => 'DISEÑO';

  @override
  String get releaseTypePerformance => 'RENDIMIENTO';

  @override
  String get releaseAudienceAll => 'TODOS';

  @override
  String get releaseAudienceStudent => 'CLIENTE';

  @override
  String get releaseAudienceCoach => 'COACH';

  @override
  String get profileUnauthorized => 'No autorizado';

  @override
  String get profileAppBarTitle => 'PERFIL';

  @override
  String get profileMyStudents => 'Mis Alumnos';

  @override
  String get profileCoachDefaultName => 'Entrenador';

  @override
  String get profileCoachDefaultBio =>
      'Entrena con propósito. Progresa sin excusas.';

  @override
  String get profileTourCoachHeroTitle => 'Identidad y Portada';

  @override
  String get profileTourCoachHeroDesc =>
      'Personaliza tu portada, foto de perfil y lema público visible para todos tus alumnos.';

  @override
  String get profileTourCoachKpisTitle => 'Métricas de Impacto';

  @override
  String get profileTourCoachKpisDesc =>
      'Supervisa de un vistazo el total de alumnos asignados, alumnos activos y aquellos que necesitan seguimiento prioritario.';

  @override
  String get profileTourCoachTabsTitle => 'Herramientas de Coach';

  @override
  String get profileTourCoachTabsDesc =>
      'Accede a tu enlace y código QR de invitación rápida, información de marca deportiva y detalles de tu cuenta.';

  @override
  String get profileTabMyBrand => 'Mi Marca';

  @override
  String get profileTabLinkQr => 'Enlace & QR';

  @override
  String get profileTabAccount => 'Cuenta';

  @override
  String get profileTabMetrics => 'Métricas';

  @override
  String get profileTabGoals => 'Objetivos';

  @override
  String get profileCoachBannerPlaceholder => 'PORTADA DE ENTRENADOR';

  @override
  String get profileChangeCover => 'Cambiar portada';

  @override
  String get profileUploadCover => 'Subir portada';

  @override
  String get profileCertifiedCoachBadge => 'COACH CERTIFICADO';

  @override
  String get profileCancelEdit => 'Cancelar edición';

  @override
  String get profileEditProfile => 'Editar Perfil';

  @override
  String get profileAboutMyBrand => 'Sobre mi marca';

  @override
  String get profileEditingInfoBadge => 'Editando información';

  @override
  String get profileSloganBioLabel => 'ESLOGAN / BIOGRAFÍA';

  @override
  String get profileNoBioRecorded => 'Sin eslogan o biografía registrada.';

  @override
  String get profileCertificationsLabel => 'CERTIFICACIONES';

  @override
  String get profileNoCertifications => 'Sin certificaciones registradas.';

  @override
  String get profileSubStatSessionsWeek => 'Sesiones/sem';

  @override
  String get profileSubStatRetention => 'Retención';

  @override
  String get profileSubStatAvgStreak => 'Racha media';

  @override
  String get profileBioHint =>
      'Ej: Entrena con propósito. Progresa sin excusas.';

  @override
  String get profileCertificationsEditLabel =>
      'CERTIFICACIONES (SEPARADAS POR COMA)';

  @override
  String get profileCertificationsHint =>
      'Personal Trainer, Nutrición deportiva, Crossfit L1';

  @override
  String get profileTagPreviewLabel => 'VISTA PREVIA DE ETIQUETAS:';

  @override
  String get profileYearsExperienceLabel => 'AÑOS DE EXPERIENCIA';

  @override
  String get profileYearsExperienceHint => 'Ej: 5';

  @override
  String get profileYearsExperienceHelper =>
      'Años de trayectoria ejerciendo como entrenador.';

  @override
  String get profileAccessCodeTitle => 'Código de acceso';

  @override
  String get profileGeneratingQr => 'Generando QR...';

  @override
  String get profileQrInstructions =>
      'Muéstrale el QR a tus alumnos o comparte el enlace directo para que se unan a tu equipo.';

  @override
  String get profileLinkCopiedButton => '¡Enlace copiado!';

  @override
  String get profileCopyRegisterLink => 'Copiar enlace de registro';

  @override
  String get profileTourStudentHeroTitle => 'Tus Indicadores Clave';

  @override
  String get profileTourStudentHeroDesc =>
      'Consulta rápida de tu Edad, Peso, Estatura (en m y cm) e IMC clasificado con semáforo de salud.';

  @override
  String get profileDefaultUserName => 'Usuario';

  @override
  String get profileStatAge => 'Edad';

  @override
  String get profileStatWeight => 'Peso';

  @override
  String get profileStatHeight => 'Altura';

  @override
  String get profileStatBmi => 'IMC';

  @override
  String get profileTourUpdateMeasuresTitle => 'Actualiza tus Medidas';

  @override
  String get profileTourUpdateMeasuresDesc =>
      'Toca aquí para registrar nuevos pesajes, ajustar tu estatura o cambiar tu nivel de actividad física.';

  @override
  String get profileBodyCompHeader => 'COMPOSICIÓN CORPORAL & BIOMETRÍA';

  @override
  String get profileBodyCompSubtitle =>
      'Métricas antropométricas y estimaciones metabólicas';

  @override
  String get profileTourBodyCompTitle => 'Composición Corporal';

  @override
  String get profileTourBodyCompDesc =>
      'Revisa tu peso, altura con equivalencia métrica, % de grasa e IMC clasificado por los rangos de la OMS.';

  @override
  String get profileBaseMetricsHeader => 'MÉTRICAS BASE';

  @override
  String profileEquivalentTo(String value) {
    return 'Equivale a $value';
  }

  @override
  String get profileBodyFatPercentLabel => '% DE GRASA';

  @override
  String get profileTourMetabolismTitle => 'Metabolismo & Gasto Diario';

  @override
  String get profileTourMetabolismDesc =>
      'Descubre cuántos kilos son de masa magra vs grasa, las calorías que quemas en reposo (TMB) y tu gasto diario total (TDEE).';

  @override
  String get profileMassDistributionHeader => 'DISTRIBUCIÓN DE MASA ESTIMADA';

  @override
  String profileFatFreeSubtitle(String percent) {
    return '$percent libre de grasa';
  }

  @override
  String profileBodyFatSubtitle(String percent) {
    return '$percent grasa corporal';
  }

  @override
  String get profileMetabolismHeader => 'METABOLISMO & GASTO ENERGÉTICO';

  @override
  String get profileBmrSubtitle => 'Gasto calórico en reposo';

  @override
  String get profileTdeeSubtitle => 'Mantenimiento con actividad';

  @override
  String get profileHealthyWeightHeader => 'PESO SALUDABLE ESTIMADO (OMS)';

  @override
  String get profileHealthyWeightDesc =>
      'Rango recomendado según IMC normopeso (18.5 - 24.9) para tu estatura.';

  @override
  String get profileHabitsHealthHeader => 'HÁBITOS & ANTECEDENTES DE SALUD';

  @override
  String get profileHabitsHealthSubtitle =>
      'Información clínica para entrenar con seguridad';

  @override
  String get profileRegisteredMedicalCondition =>
      'Condición Médica Registrada:';

  @override
  String get profileGeneralNotesLabel => 'Notas Generales:';

  @override
  String get profileNoRestrictiveConditions =>
      'Sin condiciones médicas ni alergias restrictivas registradas.';

  @override
  String get profileUpdateDataTitle => 'Actualizar Datos & Biometría';

  @override
  String get profileUpdateDataSubtitle =>
      'El IMC y métricas metabólicas se recalcularán al guardar.';

  @override
  String get profileHeightFieldLabel => 'Altura (cm o m - ej. 175 o 1.75)';

  @override
  String get profileBodyFatFieldLabel => '% de grasa';

  @override
  String get profileActivityFieldLabel =>
      'Nivel de actividad (sedentary, light, moderate, active, very_active)';

  @override
  String get profileMedicalConditionsFieldLabel => 'Condiciones médicas';

  @override
  String get profileAllergiesFieldLabel => 'Alergias';

  @override
  String get profileExperienceFieldLabel => 'Experiencia';

  @override
  String get profileNotesFieldLabel => 'Notas';

  @override
  String get profileChangesSavedSuccess => 'Cambios guardados con éxito';

  @override
  String get profileSaveError => 'Error al guardar los datos';

  @override
  String profileSaveErrorDetail(String detail) {
    return 'Error al guardar datos: $detail';
  }

  @override
  String get profileCoachKpiStudents => 'Alumnos';

  @override
  String get profileCoachKpiRoutines => 'Rutinas';

  @override
  String get profileCoachKpiRating => 'Rating';

  @override
  String get profileCoachKpiExp => 'Exp.';

  @override
  String profileYearsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count años',
      one: '1 año',
    );
    return '$_temp0';
  }

  @override
  String get profilePhotoSheetTitle => 'Foto de Perfil';

  @override
  String get profileChooseGallery => 'Elegir de la galería';

  @override
  String get profileTakePhoto => 'Tomar foto con la cámara';

  @override
  String get profileDeleteCurrentPhoto => 'Eliminar foto actual';

  @override
  String get profileSavingPhotoCloud => 'Guardando foto en la nube...';

  @override
  String get profilePhotoUpdatedSuccess =>
      '¡Foto de perfil actualizada con éxito!';

  @override
  String get profilePhotoUploadError =>
      'No se pudo subir la foto de perfil. Intenta nuevamente.';

  @override
  String get profilePhotoDeleted => 'Foto de perfil eliminada';

  @override
  String get profilePhotoDeleteError => 'Error al eliminar la foto de perfil';

  @override
  String get profileBannerSheetTitle => 'Imagen de Portada / Banner';

  @override
  String get profileSavingBannerCloud => 'Guardando banner en la nube...';

  @override
  String get profileBannerUpdatedSuccess => '¡Banner actualizado con éxito!';

  @override
  String profileBannerUploadError(String error) {
    return 'Error al subir banner: $error';
  }

  @override
  String get profileRemovingBanner => 'Eliminando banner...';

  @override
  String get profileBannerRemovedSuccess => 'Banner eliminado correctamente';

  @override
  String get profileBannerRemoveError => 'Error al eliminar el banner';

  @override
  String get exerciseTagVariant => 'Variante';

  @override
  String get exerciseTagBase => 'Base';
}

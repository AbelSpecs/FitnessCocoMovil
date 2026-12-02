import 'package:pyrosfitmovil/core/models/exercise_model.dart';
import 'package:pyrosfitmovil/features/auth/data/models/user_auth_model.dart';

/// Determina si el usuario autenticado tiene permisos de administrador.
bool isAdminUser(UserAuth? user) {
  if (user == null) return false;
  return user.isAdmin;
}

/// Determina si el usuario autenticado tiene permisos de supervisor.
bool isSupervisorUser(UserAuth? user) {
  if (user == null) return false;
  return user.isSupervisor;
}

/// Determina si el usuario puede crear o editar ejercicios de la biblioteca base.
/// - Administradores y supervisores: SÍ pueden crear y editar biblioteca base.
bool canEditGeneralExercises(UserAuth? user) {
  return isAdminUser(user) || isSupervisorUser(user);
}

/// Determina si un ejercicio pertenece al catálogo general (sin coach o no personalizado).
bool isGeneralExercise(ExerciseModel item) {
  return item.coachId == null || item.coachId == 0 || !item.isCustom;
}

/// Determina si el usuario actual puede EDITAR el ejercicio.
/// - Ejercicios generales (biblioteca base): administradores y supervisores.
/// - Ejercicios personalizados: administradores o el coach propietario.
bool canManageExercise(ExerciseModel item, UserAuth? user) {
  if (isGeneralExercise(item)) {
    return canEditGeneralExercises(user);
  }
  if (isAdminUser(user)) {
    return true;
  }
  final currentCoachId = user?.coachId ?? user?.id;
  return currentCoachId != null && item.coachId == currentCoachId;
}

/// Determina si el usuario actual puede ELIMINAR el ejercicio.
/// - Ejercicios generales (biblioteca base): ÚNICAMENTE administradores (los supervisores NO pueden borrar).
/// - Ejercicios personalizados: administradores o el coach propietario.
bool canDeleteExercise(ExerciseModel item, UserAuth? user) {
  if (isGeneralExercise(item)) {
    return isAdminUser(user);
  }
  if (isAdminUser(user)) {
    return true;
  }
  final currentCoachId = user?.coachId ?? user?.id;
  return currentCoachId != null && item.coachId == currentCoachId;
}

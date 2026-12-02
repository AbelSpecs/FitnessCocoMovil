import 'package:flutter/material.dart';
import 'package:pyrosfitmovil/core/extensions/l10n_extension.dart';
import 'package:pyrosfitmovil/core/models/exercise_model.dart';
import 'package:pyrosfitmovil/theme/app_theme.dart';

/// Fila para los selectores de ejercicios (Dropdown) con el nombre a la izquierda
/// y una etiqueta a la derecha indicando si el ejercicio es propio ("Variante")
/// o pertenece a la biblioteca general ("Base").
class ExerciseDropdownItem extends StatelessWidget {
  final ExerciseModel exercise;
  final TextStyle? textStyle;

  const ExerciseDropdownItem({
    super.key,
    required this.exercise,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bool isVariant =
        exercise.isCustom || (exercise.coachId != null && exercise.coachId! > 0);

    return Row(
      children: [
        Expanded(
          child: Text(
            exercise.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textStyle ?? const TextStyle(fontSize: 14),
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
          decoration: BoxDecoration(
            color: isVariant
                ? AppTheme.primary.withValues(alpha: 0.16)
                : Colors.white.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(6),
            border: Border.all(
              color: isVariant
                  ? AppTheme.primary.withValues(alpha: 0.45)
                  : Colors.white24,
            ),
          ),
          child: Text(
            isVariant ? l10n.exerciseTagVariant : l10n.exerciseTagBase,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.3,
              color: isVariant ? AppTheme.primaryGlow : Colors.white70,
            ),
          ),
        ),
      ],
    );
  }
}


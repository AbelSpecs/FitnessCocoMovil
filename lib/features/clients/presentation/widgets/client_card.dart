import 'package:pyrosfitmovil/core/widgets/user_avatar.dart';
import 'package:flutter/material.dart';
import 'package:pyrosfitmovil/core/extensions/l10n_extension.dart';
import 'package:pyrosfitmovil/core/models/student_info_model.dart';

class ClientCard extends StatelessWidget {
  final StudentInfo client;
  final VoidCallback onTap;

  const ClientCard({
    super.key,
    required this.client,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final String initial =
        client.name.isNotEmpty ? client.name[0].toUpperCase() : '?';

    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              // Avatar dinámico de Cloudflare R2
              UserAvatar(
                size: 56,
                userId: client.userId,
                storageKey: client.profilePictureKey,
                imageUrl: client.profilePictureUrl,
                initial: initial,
              ),
              const SizedBox(width: 16),
              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      client.name,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    // Goal Badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.secondary.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        _getGoalLabel(context, client.fitnessGoal),
                        style: theme.textTheme.labelSmall?.copyWith(
                          // color: theme.colorScheme.secondary,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.0,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.chevron_right,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getGoalLabel(BuildContext context, String goalKey) {
    final l10n = context.l10n;
    final Map<String, String> labels = {
      'muscle': l10n.goalMuscle,
      'fat-loss': l10n.goalFatLoss,
      'strength': l10n.goalStrength,
      'endurance': l10n.goalEndurance,
    };
    return labels[goalKey] ??
        (goalKey.isNotEmpty ? goalKey.toUpperCase() : l10n.clientsGoalUndefined);
  }
}

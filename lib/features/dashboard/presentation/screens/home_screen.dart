import 'package:pyrosfitmovil/core/extensions/l10n_extension.dart';
import 'package:pyrosfitmovil/core/utils/exercise_filter.dart';
import 'package:pyrosfitmovil/core/widgets/user_avatar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:pyrosfitmovil/features/auth/presentation/controllers/auth_provider.dart';
import 'package:pyrosfitmovil/features/dashboard/presentation/widgets/coach_dashboard.dart';
import 'package:pyrosfitmovil/features/dashboard/presentation/widgets/student_dashboard.dart';
import 'package:pyrosfitmovil/theme/app_theme.dart';
import 'package:logger/logger.dart';

import 'package:pyrosfitmovil/features/release_notes/presentation/widgets/whats_new_bottom_sheet.dart';
import 'package:pyrosfitmovil/features/release_notes/services/release_notes_service.dart';

final logger = Logger();

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        WhatsNewBottomSheet.checkAndShow(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final user = auth.user;
    final isIndependent = isUserIndependent(user);
    // Un usuario solo ve el panel de Coach si no es independiente, su rol es coach y tiene coachId válido
    final isCoach = !isIndependent && user?.role?.name == 'coach' && (user?.coachId ?? 0) > 0;
    logger.i('HomeScreen: Rol=${user?.role}, isIndependent=$isIndependent, isCoach=$isCoach');
    final firstName = auth.user?.firstName ?? '';

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'PYROSFIT',
          style: TextStyle(
            fontFamily: 'BebasNeue',
            fontSize: 24,
            letterSpacing: 2,
            color: AppTheme.foreground,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.auto_awesome,
              color: AppTheme.primaryGlow,
              size: 22,
            ),
            tooltip: context.l10n.homeTooltipWhatsNew,
            onPressed: () {
              WhatsNewBottomSheet.show(context);
            },
          ),
          IconButton(
            icon: const Icon(
              Icons.help_outline_rounded,
              color: AppTheme.primaryGlow,
              size: 22,
            ),
            tooltip: context.l10n.homeTooltipTour,
            onPressed: () {
              if (ReleaseNotesService.instance.isWhatsNewShowing) return;
              if (isCoach) {
                CoachDashboard.startTourIfMounted();
              } else {
                StudentDashboard.startTourIfMounted();
              }
            },
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: PopupMenuButton<String>(
              color: AppTheme.card,
              icon: UserAvatar(
                size: 34,
                storageKey: auth.user?.profilePictureKey,
                imageUrl: auth.user?.profilePictureUrl,
                initial: firstName,
                showBorder: true,
                borderColor: AppTheme.border,
              ),
              offset: const Offset(0, 48),
              onSelected: (value) async {
                if (value == 'profile') {
                  context.go('/perfil');
                } else if (value == 'novedades') {
                  context.go('/novedades');
                } else if (value == 'logout') {
                  await context.read<AuthProvider>().logout();
                  if (context.mounted) {
                    context.go('/login');
                  }
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'profile',
                  child: Row(
                    children: [
                      const Icon(Icons.person_outline, size: 20, color: AppTheme.primaryGlow),
                      const SizedBox(width: 8),
                      Text(context.l10n.homeMenuProfile,
                          style: const TextStyle(color: AppTheme.foreground)),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'novedades',
                  child: Row(
                    children: [
                      const Icon(Icons.auto_awesome, size: 20, color: AppTheme.primaryGlow),
                      const SizedBox(width: 8),
                      Text(context.l10n.homeMenuReleaseNotes,
                          style: const TextStyle(color: AppTheme.foreground)),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'logout',
                  child: Row(
                    children: [
                      const Icon(Icons.logout, size: 20, color: Colors.grey),
                      const SizedBox(width: 8),
                      Text(context.l10n.profileLogout,
                          style: const TextStyle(color: AppTheme.foreground)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: isCoach ? const CoachDashboard() : const StudentDashboard(),
      ),
    );
  }
}

import 'package:pyrosfitmovil/core/widgets/pyros_pull_to_refresh.dart';
import 'package:pyrosfitmovil/core/services/user_service.dart';
import 'package:pyrosfitmovil/core/services/storage_service.dart';
import 'package:pyrosfitmovil/core/widgets/user_avatar.dart';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:showcaseview/showcaseview.dart';
import 'package:pyrosfitmovil/core/extensions/l10n_extension.dart';
import 'package:pyrosfitmovil/core/models/student_clinical_data_model.dart';
import 'package:pyrosfitmovil/core/providers/locale_provider.dart';
import 'package:pyrosfitmovil/core/services/tutorial_service.dart';
import 'package:pyrosfitmovil/core/widgets/pyros_showcase.dart';
import 'package:pyrosfitmovil/features/auth/presentation/controllers/auth_provider.dart';
import 'package:pyrosfitmovil/features/profile/presentation/controllers/profile_provider.dart';
import 'package:pyrosfitmovil/features/release_notes/services/release_notes_service.dart';
import 'package:pyrosfitmovil/theme/app_theme.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isCopied = false;
  int _coachSelectedTab = 0;
  int _studentSelectedTab = 0;

  // Claves globales para los pasos del tutorial interactivo del alumno
  final GlobalKey _heroKpiKey = GlobalKey();
  final GlobalKey _biometricsGridKey = GlobalKey();
  final GlobalKey _metabolismCardKey = GlobalKey();
  final GlobalKey _editButtonKey = GlobalKey();
  bool _studentTutorialChecked = false;

  // Claves globales para el tutorial interactivo del Coach
  final GlobalKey _coachHeroTourKey = GlobalKey();
  final GlobalKey _coachKpisTourKey = GlobalKey();
  final GlobalKey _coachTabsTourKey = GlobalKey();
  bool _coachTutorialChecked = false;
  VoidCallback? _whatsNewListener;

  late final ShowcaseView _showcaseView;

  @override
  void initState() {
    super.initState();
    _showcaseView = ShowcaseView.register(
      scope: 'profile_tour',
      enableAutoScroll: true,
      skipIfTargetNotPresent: true,
      blurValue: 1.5,
      onFinish: () {
        final authUser = context.read<AuthProvider>().user;
        final isCoach = authUser?.role?.name == 'coach';
        TutorialService.instance.markTutorialCompleted(
          isCoach ? TutorialService.coachProfileTour : TutorialService.studentProfileTour,
        );
      },
      onDismiss: (_) {
        final authUser = context.read<AuthProvider>().user;
        final isCoach = authUser?.role?.name == 'coach';
        TutorialService.instance.markTutorialCompleted(
          isCoach ? TutorialService.coachProfileTour : TutorialService.studentProfileTour,
        );
      },
    );
  }

  @override
  void dispose() {
    if (_whatsNewListener != null) {
      ReleaseNotesService.instance.isWhatsNewOpen.removeListener(_whatsNewListener!);
      _whatsNewListener = null;
    }
    _showcaseView.unregister();
    super.dispose();
  }

  void _startProfileTour() {
    if (!mounted || ReleaseNotesService.instance.isWhatsNewShowing) return;
    _showcaseView.startShowCase([
      _heroKpiKey,
      _biometricsGridKey,
      _metabolismCardKey,
      _editButtonKey,
    ]);
  }

  void _startCoachProfileTour() {
    if (!mounted || ReleaseNotesService.instance.isWhatsNewShowing) return;
    _showcaseView.startShowCase([
      _coachHeroTourKey,
      _coachKpisTourKey,
      _coachTabsTourKey,
    ]);
  }

  void _checkAndStartStudentTutorial(ProfileProvider provider) async {
    if (_studentTutorialChecked || provider.isLoading || provider.isEditing) return;

    final releaseNotesService = ReleaseNotesService.instance;
    final hasPendingWhatsNew = await releaseNotesService.shouldShowWhatsNew();

    if (hasPendingWhatsNew || releaseNotesService.isWhatsNewShowing) {
      _whatsNewListener = () {
        if (!releaseNotesService.isWhatsNewShowing) {
          if (_whatsNewListener != null) {
            releaseNotesService.isWhatsNewOpen.removeListener(_whatsNewListener!);
            _whatsNewListener = null;
          }
          Future.delayed(const Duration(milliseconds: 350), () {
            if (mounted && !provider.isLoading && !provider.isEditing) {
              _startStudentTourIfEligible(provider);
            }
          });
        }
      };
      releaseNotesService.isWhatsNewOpen.addListener(_whatsNewListener!);
      return;
    }

    _startStudentTourIfEligible(provider);
  }

  void _startStudentTourIfEligible(ProfileProvider provider) async {
    if (_studentTutorialChecked || provider.isLoading || provider.isEditing || ReleaseNotesService.instance.isWhatsNewShowing) return;
    _studentTutorialChecked = true;
    final shouldShow = await TutorialService.instance.shouldShowTutorial(TutorialService.studentProfileTour);
    if (shouldShow && mounted && !provider.isLoading && !provider.isEditing) {
      TutorialService.instance.markTutorialStarted(TutorialService.studentProfileTour);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !provider.isLoading && !provider.isEditing) {
          _startProfileTour();
        }
      });
    }
  }

  void _checkAndStartCoachTutorial(ProfileProvider provider) async {
    if (_coachTutorialChecked || provider.isLoading || provider.isEditing) return;

    final releaseNotesService = ReleaseNotesService.instance;
    final hasPendingWhatsNew = await releaseNotesService.shouldShowWhatsNew();

    if (hasPendingWhatsNew || releaseNotesService.isWhatsNewShowing) {
      _whatsNewListener = () {
        if (!releaseNotesService.isWhatsNewShowing) {
          if (_whatsNewListener != null) {
            releaseNotesService.isWhatsNewOpen.removeListener(_whatsNewListener!);
            _whatsNewListener = null;
          }
          Future.delayed(const Duration(milliseconds: 350), () {
            if (mounted && !provider.isLoading && !provider.isEditing) {
              _startCoachTourIfEligible(provider);
            }
          });
        }
      };
      releaseNotesService.isWhatsNewOpen.addListener(_whatsNewListener!);
      return;
    }

    _startCoachTourIfEligible(provider);
  }

  void _startCoachTourIfEligible(ProfileProvider provider) async {
    if (_coachTutorialChecked || provider.isLoading || provider.isEditing || ReleaseNotesService.instance.isWhatsNewShowing) return;
    _coachTutorialChecked = true;
    final shouldShow = await TutorialService.instance.shouldShowTutorial(TutorialService.coachProfileTour);
    if (shouldShow && mounted && !provider.isLoading && !provider.isEditing) {
      TutorialService.instance.markTutorialStarted(TutorialService.coachProfileTour);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !provider.isLoading && !provider.isEditing) {
          _startCoachProfileTour();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final authUser = context.select((AuthProvider p) => p.user);
    if (authUser == null) {
      return Scaffold(
        body: Center(child: Text(l10n.profileUnauthorized)),
      );
    }

    final isCoach = authUser.role?.name == 'coach';

    return ChangeNotifierProvider(
      create: (_) => ProfileProvider()..fetchProfile(authUser.id, isCoach, authProvider: context.read<AuthProvider>()),
      child: Scaffold(
        backgroundColor: AppTheme.background,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(
            l10n.profileAppBarTitle,
            style: const TextStyle(
              fontFamily: 'BebasNeue',
              fontSize: 26,
              letterSpacing: 2,
              color: AppTheme.foreground,
            ),
          ),
          actions: [
            if (isCoach)
              IconButton(
                icon: const Icon(Icons.people_alt_outlined, color: AppTheme.primaryGlow),
                tooltip: l10n.profileMyStudents,
                onPressed: () => context.go('/clientes'),
              ),
            IconButton(
              icon: const Icon(Icons.help_outline_rounded, color: AppTheme.primaryGlow),
              tooltip: l10n.homeTooltipTour,
              onPressed: () {
                if (ReleaseNotesService.instance.isWhatsNewShowing) return;
                if (isCoach) {
                  if (_coachSelectedTab != 0) {
                    setState(() => _coachSelectedTab = 0);
                  }
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    _startCoachProfileTour();
                  });
                } else {
                  if (_studentSelectedTab != 0) {
                    setState(() => _studentSelectedTab = 0);
                  }
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    _startProfileTour();
                  });
                }
              },
            ),
          ],
        ),
        body: SafeArea(
          child: Consumer<ProfileProvider>(
            builder: (context, provider, child) {
              if (provider.isLoading) {
                return const Center(
                  child: CircularProgressIndicator(color: AppTheme.primary),
                );
              }

              if (isCoach) {
                _checkAndStartCoachTutorial(provider);
              } else {
                _checkAndStartStudentTutorial(provider);
              }

              return context.pyrosStyles.buildMeshBackground(
                child: PyrosPullToRefresh(
                  onRefresh: () async {
                    await provider.fetchProfile(
                      authUser.id,
                      isCoach,
                      authProvider: context.read<AuthProvider>(),
                    );
                  },
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (isCoach) ...[
                          _buildCoachProfile(context, provider, authUser.firstName),
                        ] else ...[
                          _buildStudentProfile(context, provider, authUser.firstName),
                        ],
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  // =========================================================================
  // COACH PROFILE VIEW
  // =========================================================================

  Widget _buildCoachProfile(BuildContext context, ProfileProvider provider, String? firstName) {
    final l10n = context.l10n;
    final coachData = provider.coachData;
    final isVerified = coachData?['isVerified'] == true;
    final authUser = context.read<AuthProvider>().user;
    final bannerUrl = provider.isEditing
        ? (provider.editingBannerUrl != null && provider.editingBannerUrl!.trim().isNotEmpty
            ? provider.editingBannerUrl
            : null)
        : (provider.bannerPictureUrl ??
            provider.bannerPictureKey ??
            provider.editingBannerUrl ??
            authUser?.bannerPictureUrl ??
            authUser?.bannerPictureKey);

    final String fullName =
        '${firstName ?? l10n.profileCoachDefaultName} ${provider.userData?['lastName'] ?? ''}'.trim();
    final String initial = fullName.isNotEmpty ? fullName.substring(0, 1).toUpperCase() : 'C';

    final String bio = (provider.isEditing ? provider.editingBio : coachData?['bio']) ??
        l10n.profileCoachDefaultBio;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // 1. HERO HEADER MÓVIL (Banner + Avatar Centrado + Identidad + Acciones Rápidas)
        PyrosShowcase(
          showcaseKey: _coachHeroTourKey,
          scope: 'profile_tour',
          title: l10n.profileTourCoachHeroTitle,
          description: l10n.profileTourCoachHeroDesc,
          child: _buildCoachHeroHeader(
            context,
            provider,
            bannerUrl: bannerUrl,
            fullName: fullName,
            initial: initial,
            bio: bio,
            isVerified: isVerified,
          ),
        ),
        const SizedBox(height: 16),

        // 2. FILA DE MÉTRICAS RÁPIDAS (KPIs)
        PyrosShowcase(
          showcaseKey: _coachKpisTourKey,
          scope: 'profile_tour',
          title: l10n.profileTourCoachKpisTitle,
          description: l10n.profileTourCoachKpisDesc,
          child: _buildCoachKpisRow(context, provider),
        ),
        const SizedBox(height: 20),

        // 3. SELECTOR DE PESTAÑAS NATIVO O MODO EDICIÓN
        if (!provider.isEditing) ...[
          PyrosShowcase(
            showcaseKey: _coachTabsTourKey,
            scope: 'profile_tour',
            title: l10n.profileTourCoachTabsTitle,
            description: l10n.profileTourCoachTabsDesc,
            child: _buildMobileSegmentedTabs(
              tabs: [l10n.profileTabMyBrand, l10n.profileTabLinkQr, l10n.profileTabAccount],
              selectedIndex: _coachSelectedTab,
              onTabSelected: (index) => setState(() => _coachSelectedTab = index),
            ),
          ),
          const SizedBox(height: 16),

          // Contenido de la pestaña activa
          if (_coachSelectedTab == 0)
            _buildCoachBrandCard(context, provider, bio)
          else if (_coachSelectedTab == 1)
            _buildCoachQrCard(context, provider)
          else
            _buildCoachAccountCard(context, provider, authUser),
        ] else ...[
          // Modo edición de perfil enfocado
          _buildCoachBrandCard(context, provider, bio),
          const SizedBox(height: 16),
          _buildActionButtons(context, provider),
        ],
      ],
    );
  }

  Widget _buildCoachHeroHeader(
    BuildContext context,
    ProfileProvider provider, {
    required String? bannerUrl,
    required String fullName,
    required String initial,
    required String bio,
    required bool isVerified,
  }) {
    final l10n = context.l10n;
    final hasBanner = bannerUrl != null && bannerUrl.trim().isNotEmpty;

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF18181B).withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.border.withValues(alpha: 0.8)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.45),
            blurRadius: 24,
            offset: const Offset(0, 10),
          )
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          // 1. ÁREA DE PORTADA / BANNER
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.bottomCenter,
            children: [
              Container(
                height: 165,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppTheme.primary.withValues(alpha: 0.3),
                      const Color(0xFF18181B),
                      AppTheme.primary.withValues(alpha: 0.15),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: hasBanner
                    ? _renderBannerImage(bannerUrl)
                    : Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.photo_library_outlined,
                              size: 38,
                              color: AppTheme.primary.withValues(alpha: 0.6),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              l10n.profileCoachBannerPlaceholder,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 2,
                                color: Colors.white.withValues(alpha: 0.5),
                              ),
                            ),
                          ],
                        ),
                      ),
              ),

              // Gradient Overlay sutil
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.2),
                        const Color(0xFF18181B).withValues(alpha: 0.85),
                      ],
                    ),
                  ),
                ),
              ),

              // Botones flotantes de portada
              Positioned(
                top: 10,
                right: 10,
                child: Row(
                  children: [
                    if (hasBanner) ...[
                      Material(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(10),
                        child: InkWell(
                          onTap: () => _removeBanner(context, provider),
                          borderRadius: BorderRadius.circular(10),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                            child: Icon(Icons.delete_outline_rounded, size: 16, color: Colors.redAccent),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                    Material(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(10),
                      child: InkWell(
                        onTap: () => _showBannerOptions(context, provider),
                        borderRadius: BorderRadius.circular(10),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.camera_alt_rounded, size: 15, color: AppTheme.primaryGlow),
                              const SizedBox(width: 5),
                              Text(
                                hasBanner ? l10n.profileChangeCover : l10n.profileUploadCover,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Avatar Centrado con Halo de Fuego y Badge de Cámara
              Positioned(
                bottom: -40,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.primary.withValues(alpha: 0.4),
                            blurRadius: 20,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: UserAvatar(
                        size: 84,
                        shape: BoxShape.circle,
                        showBorder: true,
                        borderColor: const Color(0xFF18181B),
                        storageKey: provider.profilePictureKey,
                        imageUrl: provider.profilePictureUrl,
                        initial: initial,
                        onTap: () => _showAvatarOptions(context, provider),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: GestureDetector(
                        onTap: () => _showAvatarOptions(context, provider),
                        child: Container(
                          padding: const EdgeInsets.all(7),
                          decoration: BoxDecoration(
                            color: AppTheme.primary,
                            shape: BoxShape.circle,
                            border: Border.all(color: const Color(0xFF18181B), width: 2.5),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.5),
                                blurRadius: 6,
                              ),
                            ],
                          ),
                          child: const Icon(Icons.camera_alt_rounded, size: 14, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 48),

          // 2. IDENTIDAD CENTRAL DEL ENTRENADOR
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text(
                        fullName,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    if (isVerified) ...[
                      const SizedBox(width: 6),
                      const Icon(Icons.verified_rounded, size: 18, color: Color(0xFF34D399)),
                    ],
                  ],
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppTheme.primary.withValues(alpha: 0.3)),
                  ),
                  child: Text(
                    l10n.profileCertifiedCoachBadge,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                      color: AppTheme.primaryGlow,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  '“$bio”',
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontStyle: FontStyle.italic,
                    color: Colors.white70,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 18),

                // Botones de acción móviles estilizados
                Row(
                  children: [
                    Expanded(
                      child: provider.isEditing
                          ? OutlinedButton.icon(
                              onPressed: () => provider.setEditing(false),
                              icon: const Icon(Icons.close_rounded, size: 16),
                              label: Text(l10n.profileCancelEdit),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.white70,
                                side: const BorderSide(color: AppTheme.border),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                padding: const EdgeInsets.symmetric(vertical: 12),
                              ),
                            )
                          : OutlinedButton.icon(
                              onPressed: () => provider.setEditing(true),
                              icon: const Icon(Icons.edit_rounded, size: 16, color: AppTheme.primaryGlow),
                              label: Text(l10n.profileEditProfile),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.white,
                                side: BorderSide(color: AppTheme.primary.withValues(alpha: 0.5)),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                padding: const EdgeInsets.symmetric(vertical: 12),
                              ),
                            ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => context.go('/clientes'),
                        icon: const Icon(Icons.people_alt_rounded, size: 16),
                        label: Text(l10n.profileMyStudents),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.primary,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCoachBrandCard(BuildContext context, ProfileProvider provider, String bio) {
    final l10n = context.l10n;
    final certsRaw = provider.isEditing
        ? (provider.editingCertifications ?? '')
        : (provider.coachProfile?.certifications ??
            provider.coachData?['certifications']?.toString() ??
            '');

    final certList = certsRaw
        .split(',')
        .map((c) => c.trim())
        .where((c) => c.isNotEmpty)
        .toList();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF18181B).withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.border.withValues(alpha: 0.8)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.military_tech_rounded, color: AppTheme.primaryGlow, size: 22),
                  const SizedBox(width: 8),
                  Text(
                    l10n.profileAboutMyBrand,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              if (provider.isEditing)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppTheme.primary.withValues(alpha: 0.3)),
                  ),
                  child: Text(
                    l10n.profileEditingInfoBadge,
                    style: const TextStyle(color: AppTheme.primaryGlow, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),

          if (!provider.isEditing) ...[
            // View Mode
            Text(
              l10n.profileSloganBioLabel,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
                color: Colors.white54,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              bio.trim().isNotEmpty ? '"$bio"' : l10n.profileNoBioRecorded,
              style: TextStyle(
                fontSize: 14,
                color: bio.trim().isNotEmpty ? Colors.white : Colors.white38,
                fontStyle: bio.trim().isNotEmpty ? FontStyle.italic : FontStyle.normal,
                height: 1.3,
              ),
            ),
            const SizedBox(height: 16),

            Text(
              l10n.profileCertificationsLabel,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
                color: Colors.white54,
              ),
            ),
            const SizedBox(height: 8),
            if (certList.isEmpty)
              Text(
                l10n.profileNoCertifications,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.white38,
                  fontStyle: FontStyle.italic,
                ),
              )
            else
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: certList
                    .map((cert) => Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.35),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppTheme.border),
                          ),
                          child: Text(
                            cert,
                            style: const TextStyle(color: Colors.white70, fontSize: 12),
                          ),
                        ))
                    .toList(),
              ),
            const SizedBox(height: 18),

            // Performance sub-stats
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.25),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.border.withValues(alpha: 0.4)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildSubStat(l10n.profileSubStatSessionsWeek, '${provider.coachSessionsPerWeek}'),
                  _buildStatDivider(),
                  _buildSubStat(l10n.profileSubStatRetention, '${provider.coachRetentionRate}%'),
                  _buildStatDivider(),
                  _buildSubStat(l10n.profileSubStatAvgStreak, '${provider.coachAverageStreak}d'),
                ],
              ),
            ),
          ] else ...[
            // Edit Mode
            Text(
              l10n.profileSloganBioLabel,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
                color: Colors.white54,
              ),
            ),
            const SizedBox(height: 6),
            TextFormField(
              initialValue: provider.editingBio ?? '',
              onChanged: (v) => provider.updateCoachField('bio', v),
              maxLines: 3,
              style: const TextStyle(color: Colors.white, fontSize: 13),
              decoration: InputDecoration(
                hintText: l10n.profileBioHint,
                hintStyle: const TextStyle(color: Colors.white30, fontSize: 13),
                filled: true,
                fillColor: const Color(0xFF27272A).withValues(alpha: 0.6),
                contentPadding: const EdgeInsets.all(12),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: AppTheme.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: AppTheme.primary, width: 1.5),
                ),
              ),
            ),
            const SizedBox(height: 16),

            Text(
              l10n.profileCertificationsEditLabel,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
                color: Colors.white54,
              ),
            ),
            const SizedBox(height: 6),
            TextFormField(
              initialValue: provider.editingCertifications ?? '',
              onChanged: (v) => provider.updateCoachField('certifications', v),
              style: const TextStyle(color: Colors.white, fontSize: 13),
              decoration: InputDecoration(
                hintText: l10n.profileCertificationsHint,
                hintStyle: const TextStyle(color: Colors.white30, fontSize: 13),
                filled: true,
                fillColor: const Color(0xFF27272A).withValues(alpha: 0.6),
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: AppTheme.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: AppTheme.primary, width: 1.5),
                ),
              ),
            ),

            // Live tag preview
            if (certList.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(
                l10n.profileTagPreviewLabel,
                style: const TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                  color: Colors.white38,
                ),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: certList
                    .map((tag) => Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppTheme.primary.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AppTheme.primary.withValues(alpha: 0.3)),
                          ),
                          child: Text(
                            tag,
                            style: const TextStyle(color: AppTheme.primaryGlow, fontSize: 11),
                          ),
                        ))
                    .toList(),
              ),
            ],
            const SizedBox(height: 16),
            Text(
              l10n.profileYearsExperienceLabel,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
                color: Colors.white54,
              ),
            ),
            const SizedBox(height: 6),
            TextFormField(
              initialValue: (provider.editingYearsOfExperience ?? provider.coachExperienceYears).toString(),
              keyboardType: TextInputType.number,
              onChanged: (v) => provider.updateCoachField('yearsOfExperience', v),
              style: const TextStyle(color: Colors.white, fontSize: 13),
              decoration: InputDecoration(
                hintText: l10n.profileYearsExperienceHint,
                hintStyle: const TextStyle(color: Colors.white30, fontSize: 13),
                filled: true,
                fillColor: const Color(0xFF27272A).withValues(alpha: 0.6),
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: AppTheme.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: AppTheme.primary, width: 1.5),
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              l10n.profileYearsExperienceHelper,
              style: const TextStyle(fontSize: 11, color: Colors.white38),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSubStat(String label, String value) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: Colors.white54,
          ),
        ),
      ],
    );
  }

  Widget _buildCoachQrCard(BuildContext context, ProfileProvider provider) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF18181B).withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.border.withValues(alpha: 0.8)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.qr_code_2_rounded, color: AppTheme.primaryGlow, size: 24),
              const SizedBox(width: 8),
              Text(
                l10n.profileAccessCodeTitle,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          if (provider.qrBase64 != null) ...[
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Image.memory(
                base64Decode(provider.qrBase64!),
                width: 180,
                height: 180,
                fit: BoxFit.contain,
              ),
            ),
          ] else ...[
            Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.border),
              ),
              child: Center(
                child: Text(l10n.profileGeneratingQr, style: const TextStyle(color: Colors.grey, fontSize: 13)),
              ),
            ),
          ],
          const SizedBox(height: 12),

          Text(
            l10n.profileQrInstructions,
            style: const TextStyle(color: Colors.white60, fontSize: 12, height: 1.3),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),

          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              onPressed: () async {
                final targetUrl = provider.urlToShare ?? '';
                if (targetUrl.isNotEmpty) {
                  await Clipboard.setData(ClipboardData(text: targetUrl));
                  setState(() => _isCopied = true);
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(l10n.exerciseVideoLinkCopied),
                        backgroundColor: const Color(0xFF10B981),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  }
                  Future.delayed(const Duration(milliseconds: 2500), () {
                    if (mounted) setState(() => _isCopied = false);
                  });
                }
              },
              icon: Icon(
                _isCopied ? Icons.check_circle_rounded : Icons.copy_rounded,
                size: 18,
                color: _isCopied ? Colors.white : AppTheme.primaryGlow,
              ),
              label: Text(
                _isCopied ? l10n.profileLinkCopiedButton : l10n.profileCopyRegisterLink,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: _isCopied
                    ? const Color(0xFF10B981)
                    : const Color(0xFF27272A),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                side: BorderSide(
                  color: _isCopied
                      ? const Color(0xFF34D399)
                      : AppTheme.border,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _renderBannerImage(String? banner) {
    if (banner == null || banner.trim().isEmpty) {
      return const SizedBox.shrink();
    }
    final trimmed = banner.trim();

    if (trimmed.startsWith('data:image')) {
      try {
        final cleanBase64 = trimmed.contains(',') ? trimmed.split(',')[1] : trimmed;
        final bytes = base64Decode(cleanBase64);
        return Image.memory(
          bytes,
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
        );
      } catch (e) {
        return const Center(child: Icon(Icons.broken_image, color: Colors.grey));
      }
    }

    final effectiveUrl = StorageService.getServeUrl(trimmed);
    if (effectiveUrl.isEmpty) {
      return const SizedBox.shrink();
    }

    return Image.network(
      effectiveUrl,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Container(
          color: const Color(0xFF18181B),
          child: const Center(
            child: SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primary),
              ),
            ),
          ),
        );
      },
      errorBuilder: (_, __, ___) => Container(
        color: const Color(0xFF18181B),
        child: const Center(
          child: Icon(Icons.broken_image, color: Colors.grey, size: 36),
        ),
      ),
    );
  }



  // =========================================================================
  // STUDENT PROFILE VIEW
  // =========================================================================

  StudentClinicalData _getStudentClinicalData(ProfileProvider provider) {
    return StudentClinicalData.fromJson({
      ...?provider.studentData,
      'birthdate': provider.studentData?['birthdate'] ?? provider.userData?['birthdate'],
      if (provider.isEditing) ...{
        'weight': provider.editingWeight,
        'height': provider.editingHeight,
        'bodyFatPercentage': provider.editingBodyFatPercentage,
        'activityLevel': provider.editingActivityLevel,
        'medicalConditions': provider.editingMedicalConditions,
        'allergies': provider.editingAllergies,
        'fitnessGoal': provider.editingFitnessGoal,
      },
    });
  }

  Widget _buildStudentProfile(BuildContext context, ProfileProvider provider, String? firstName) {
    final l10n = context.l10n;
    final authUser = context.read<AuthProvider>().user;
    final clinicalData = _getStudentClinicalData(provider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PyrosShowcase(
          scope: 'profile_tour',
          showcaseKey: _heroKpiKey,
          title: l10n.profileTourStudentHeroTitle,
          description: l10n.profileTourStudentHeroDesc,
          child: _buildHeroCard(context, provider, firstName, clinicalData),
        ),
        const SizedBox(height: 16),

        if (!provider.isEditing) ...[
          _buildMobileSegmentedTabs(
            tabs: [l10n.profileTabMetrics, l10n.profileTabGoals, l10n.profileTabAccount],
            selectedIndex: _studentSelectedTab,
            onTabSelected: (index) => setState(() => _studentSelectedTab = index),
          ),
          const SizedBox(height: 16),

          if (_studentSelectedTab == 0)
            _buildStudentBiometricsDashboard(context, provider, clinicalData)
          else if (_studentSelectedTab == 1)
            _buildGoalsSection(context, provider)
          else
            _buildCoachAccountCard(context, provider, authUser),
        ] else ...[
          _buildBasicDataForm(context, provider),
          const SizedBox(height: 16),
          _buildGoalsSection(context, provider),
          const SizedBox(height: 24),
          _buildActionButtons(context, provider),
        ],
      ],
    );
  }

  Widget _buildHeroCard(
    BuildContext context,
    ProfileProvider provider,
    String? firstName,
    StudentClinicalData clinicalData,
  ) {
    final l10n = context.l10n;
    final initial = (firstName != null && firstName.isNotEmpty)
        ? firstName.substring(0, 1).toUpperCase()
        : 'U';

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF18181B).withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.border.withValues(alpha: 0.8)),
      ),
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              UserAvatar(
                size: 80,
                shape: BoxShape.circle,
                storageKey: provider.profilePictureKey,
                imageUrl: provider.profilePictureUrl,
                initial: initial,
                onTap: () => _showAvatarOptions(context, provider),
              ),
              Positioned(
                bottom: -2,
                right: -2,
                child: GestureDetector(
                  onTap: () => _showAvatarOptions(context, provider),
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppTheme.primary,
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFF18181B), width: 2.5),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.5),
                          blurRadius: 6,
                        ),
                      ],
                    ),
                    child: const Icon(Icons.camera_alt_rounded, size: 14, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            firstName ?? l10n.profileDefaultUserName,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStat(l10n.profileStatAge, clinicalData.age != null ? '${clinicalData.age}' : '--'),
              _buildStatDivider(),
              _buildStat(l10n.profileStatWeight, clinicalData.weight != null ? '${clinicalData.weight!.toStringAsFixed(1)} kg' : '--'),
              _buildStatDivider(),
              _buildStat(
                l10n.profileStatHeight,
                clinicalData.formattedHeightMeters,
                subtitle: clinicalData.formattedHeightCm != '--' ? clinicalData.formattedHeightCm : null,
              ),
              _buildStatDivider(),
              _buildStat(
                l10n.profileStatBmi,
                clinicalData.bmi != null ? clinicalData.bmi!.toStringAsFixed(1) : '--',
                valueColor: clinicalData.bmiColor,
              ),
            ],
          ),
          if (!provider.isEditing)
            Padding(
              padding: const EdgeInsets.only(top: 20),
              child: SizedBox(
                width: double.infinity,
                child: PyrosShowcase(
                  scope: 'profile_tour',
                  showcaseKey: _editButtonKey,
                  title: l10n.profileTourUpdateMeasuresTitle,
                  description: l10n.profileTourUpdateMeasuresDesc,
                  hasNext: false,
                  finishButtonText: l10n.commonUnderstood,
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.edit, size: 16, color: AppTheme.primaryGlow),
                    label: Text(l10n.profileEditProfile),
                    onPressed: () => provider.setEditing(true),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: AppTheme.border),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ),
              ),
            )
        ],
      ),
    );
  }

  Widget _buildStat(String label, String value, {Color? valueColor, String? subtitle}) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: valueColor ?? Colors.white,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 1),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 10, color: Colors.white70),
          ),
        ],
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
      ],
    );
  }

  /// Dashboard moderno con todas las métricas antropométricas y metabólicas para el cliente
  Widget _buildStudentBiometricsDashboard(
    BuildContext context,
    ProfileProvider provider,
    StudentClinicalData data,
  ) {
    final l10n = context.l10n;
    final healthyRange = data.healthyWeightRange;
    final hasAlert = data.hasHealthAlert;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // 1. TARJETA PRINCIPAL DE ANTROPOMETRÍA Y COMPOSICIÓN CORPORAL
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFF18181B).withValues(alpha: 0.85),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppTheme.border.withValues(alpha: 0.8)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.primary.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.monitor_heart_rounded, color: AppTheme.primaryGlow, size: 20),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.profileBodyCompHeader,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.0,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.profileBodyCompSubtitle,
                          style: const TextStyle(fontSize: 11, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // Métricas Base
              PyrosShowcase(
                scope: 'profile_tour',
                showcaseKey: _biometricsGridKey,
                title: l10n.profileTourBodyCompTitle,
                description: l10n.profileTourBodyCompDesc,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.profileBaseMetricsHeader,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.0,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 8),

                    // Grid 1: Peso y Altura
                    Row(
                      children: [
                        _buildBiometricTile(
                          icon: Icons.scale_rounded,
                          label: l10n.clinicalMetricWeight,
                          value: data.localizedWeight(l10n),
                        ),
                        const SizedBox(width: 10),
                        _buildBiometricTile(
                          icon: Icons.height_rounded,
                          label: l10n.clinicalMetricHeight,
                          value: data.formattedHeightCm,
                          subtitle: data.formattedHeightMeters != '--'
                              ? l10n.profileEquivalentTo(data.formattedHeightMeters)
                              : null,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Grid 2: % Grasa e IMC (OMS)
                    Row(
                      children: [
                        _buildBiometricTile(
                          icon: Icons.pie_chart_outline_rounded,
                          label: l10n.profileBodyFatPercentLabel,
                          value: data.localizedBodyFat(l10n),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: const Color(0xFF0F172A),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: data.bmiColor.withValues(alpha: 0.5)),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.health_and_safety_rounded, color: data.bmiColor, size: 16),
                                    const SizedBox(width: 6),
                                    Text(
                                      l10n.clinicalMetricBmiWho,
                                      style: const TextStyle(
                                        fontSize: 10,
                                        color: Colors.grey,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.baseline,
                                  textBaseline: TextBaseline.alphabetic,
                                  children: [
                                    Text(
                                      data.bmi != null ? data.bmi!.toStringAsFixed(1) : '--',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: data.bmiColor,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Flexible(
                                      child: Text(
                                        data.localizedBmiCategory(l10n),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                          color: data.bmiColor,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Subtítulo: Distribución de Masa Estimada y Metabolismo
              PyrosShowcase(
                scope: 'profile_tour',
                showcaseKey: _metabolismCardKey,
                title: l10n.profileTourMetabolismTitle,
                description: l10n.profileTourMetabolismDesc,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.profileMassDistributionHeader,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.0,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 8),

                    Row(
                      children: [
                        _buildBiometricTile(
                          icon: Icons.fitness_center_rounded,
                          iconColor: AppTheme.primaryGlow,
                          label: l10n.clinicalMetricLeanMass,
                          value: data.formattedLeanMass,
                          subtitle: data.leanMassPercentage != null
                              ? l10n.profileFatFreeSubtitle(data.formattedLeanPercentage)
                              : null,
                        ),
                        const SizedBox(width: 10),
                        _buildBiometricTile(
                          icon: Icons.water_drop_outlined,
                          iconColor: const Color(0xFFF59E0B),
                          label: l10n.clinicalMetricFatMass,
                          value: data.formattedFatMass,
                          subtitle: data.bodyFatPercentage != null
                              ? l10n.profileBodyFatSubtitle(data.localizedBodyFat(l10n))
                              : null,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Subtítulo: Metabolismo & Gasto Energético
                    Text(
                      l10n.profileMetabolismHeader,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.0,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 8),

                    Row(
                      children: [
                        _buildBiometricTile(
                          icon: Icons.local_fire_department_rounded,
                          iconColor: const Color(0xFFFB923C),
                          label: l10n.clinicalMetricBmr,
                          value: data.formattedBMR,
                          subtitle: l10n.profileBmrSubtitle,
                        ),
                        const SizedBox(width: 10),
                        _buildBiometricTile(
                          icon: Icons.bolt_rounded,
                          iconColor: const Color(0xFFFACC15),
                          label: l10n.clinicalMetricTdee,
                          value: data.formattedTDEE,
                          subtitle: l10n.profileTdeeSubtitle,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Rango de Peso Saludable (si hay altura)
              if (healthyRange != null) ...[
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0F172A),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFF10B981).withValues(alpha: 0.35)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color(0xFF10B981).withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.health_and_safety_rounded, color: Color(0xFF34D399), size: 18),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.profileHealthyWeightHeader,
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.8,
                                color: Color(0xFF34D399),
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              '${healthyRange.$1.toStringAsFixed(1)} kg - ${healthyRange.$2.toStringAsFixed(1)} kg',
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              l10n.profileHealthyWeightDesc,
                              style: const TextStyle(fontSize: 10, color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 16),

        // 2. TARJETA DE HÁBITOS, CONDICIONES & NOTAS
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFF18181B).withValues(alpha: 0.85),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: hasAlert
                  ? const Color(0xFFF59E0B).withValues(alpha: 0.5)
                  : AppTheme.border.withValues(alpha: 0.8),
            ),
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: hasAlert
                          ? const Color(0xFFF59E0B).withValues(alpha: 0.15)
                          : AppTheme.primary.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      hasAlert ? Icons.health_and_safety_rounded : Icons.fitness_center_rounded,
                      color: hasAlert ? const Color(0xFFFBBF24) : AppTheme.primaryGlow,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.profileHabitsHealthHeader,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.0,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.profileHabitsHealthSubtitle,
                          style: const TextStyle(fontSize: 11, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Nivel de Actividad
              _buildBiometricProfileRow(
                l10n.clinicalActivityLevel,
                data.localizedActivityLevel(l10n),
                Icons.directions_run_rounded,
              ),
              const Divider(height: 16, color: Color(0xFF27272A)),

              // Experiencia
              _buildBiometricProfileRow(
                l10n.clinicalFitnessExperience,
                data.localizedExperience(l10n),
                Icons.sports_gymnastics_rounded,
              ),
              const Divider(height: 16, color: Color(0xFF27272A)),

              // Objetivo
              _buildBiometricProfileRow(
                l10n.clinicalMainGoal,
                data.localizedGoal(l10n),
                Icons.flag_rounded,
              ),

              // Alertas Médicas si existen
              if (data.hasMedicalConditions) ...[
                const SizedBox(height: 14),
                _buildBiometricAlertTile(
                  title: l10n.profileRegisteredMedicalCondition,
                  content: data.medicalConditions!,
                  icon: Icons.health_and_safety_rounded,
                  accentColor: const Color(0xFFEF4444),
                  bgColor: const Color(0xFF450A0A),
                ),
              ],

              if (data.hasAllergies) ...[
                const SizedBox(height: 10),
                _buildBiometricAlertTile(
                  title: l10n.clinicalRegisteredAllergies,
                  content: data.allergies!,
                  icon: Icons.warning_amber_rounded,
                  accentColor: const Color(0xFFF59E0B),
                  bgColor: const Color(0xFF451A03),
                ),
              ],

              if (data.hasGeneralNotes) ...[
                const SizedBox(height: 10),
                _buildBiometricAlertTile(
                  title: l10n.profileGeneralNotesLabel,
                  content: data.generalNotes!,
                  icon: Icons.notes_rounded,
                  accentColor: AppTheme.primary,
                  bgColor: const Color(0xFF18181B),
                ),
              ],

              if (!data.hasHealthAlert && !data.hasGeneralNotes) ...[
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF10B981).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFF10B981).withValues(alpha: 0.3)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.check_circle_outline_rounded, color: Color(0xFF34D399), size: 16),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          l10n.profileNoRestrictiveConditions,
                          style: const TextStyle(color: Color(0xFF34D399), fontSize: 11),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBiometricTile({
    required IconData icon,
    required String label,
    required String value,
    Color? iconColor,
    String? subtitle,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF0F172A),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppTheme.border.withValues(alpha: 0.5)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: iconColor ?? AppTheme.primary, size: 16),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 2),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 10,
                  color: Colors.white54,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildBiometricProfileRow(String label, String value, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 15, color: AppTheme.primary),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w600),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: const TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }

  Widget _buildBiometricAlertTile({
    required String title,
    required String content,
    required IconData icon,
    required Color accentColor,
    required Color bgColor,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bgColor.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accentColor.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: accentColor, size: 15),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: accentColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            content,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.white,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBasicDataForm(BuildContext context, ProfileProvider provider) {
    final l10n = context.l10n;
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF18181B).withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.border.withValues(alpha: 0.8)),
      ),
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppTheme.primary.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.edit_note_rounded, color: AppTheme.primaryGlow, size: 20),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.profileUpdateDataTitle,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.profileUpdateDataSubtitle,
                      style: const TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildTextField(
            l10n.authWeightKgLabel,
            provider.editingWeight?.toString() ?? '',
            provider.isEditing,
            (v) => provider.updateField('weight', v),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
          ),
          _buildTextField(
            l10n.profileHeightFieldLabel,
            provider.editingHeight != null
                ? (provider.editingHeight! >= 3.0
                    ? provider.editingHeight!.toStringAsFixed(0)
                    : provider.editingHeight!.toStringAsFixed(2))
                : '',
            provider.isEditing,
            (v) => provider.updateField('height', v),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
          ),
          _buildTextField(
            l10n.profileBodyFatFieldLabel,
            provider.editingBodyFatPercentage?.toString() ?? '',
            provider.isEditing,
            (v) => provider.updateField('bodyFatPercentage', v),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
          ),
          _buildTextField(
            l10n.profileActivityFieldLabel,
            provider.editingActivityLevel ?? '',
            provider.isEditing,
            (v) => provider.updateField('activityLevel', v),
          ),
          _buildTextField(
            l10n.profileMedicalConditionsFieldLabel,
            provider.editingMedicalConditions ?? '',
            provider.isEditing,
            (v) => provider.updateField('medicalConditions', v),
          ),
          _buildTextField(
            l10n.profileAllergiesFieldLabel,
            provider.editingAllergies ?? '',
            provider.isEditing,
            (v) => provider.updateField('allergies', v),
          ),
          _buildTextField(
            l10n.profileExperienceFieldLabel,
            provider.editingFitnessExperience ?? '',
            provider.isEditing,
            (v) => provider.updateField('fitnessExperience', v),
          ),
          _buildTextField(
            l10n.profileNotesFieldLabel,
            provider.editingGeneralNotes ?? '',
            provider.isEditing,
            (v) => provider.updateField('generalNotes', v),
            maxLines: 3,
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(
      String label, String value, bool enabled, Function(String)? onChanged,
      {TextInputType keyboardType = TextInputType.text, int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: TextFormField(
        key: ValueKey('field_${label}_$enabled'),
        initialValue: value,
        enabled: enabled,
        onChanged: onChanged,
        keyboardType: keyboardType,
        maxLines: maxLines,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.grey),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppTheme.border)),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppTheme.border)),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppTheme.primary)),
          filled: true,
          fillColor:
              enabled ? const Color(0xFF27272A).withValues(alpha: 0.6) : Colors.white.withValues(alpha: 0.04),
        ),
      ),
    );
  }

  Widget _buildGoalsSection(BuildContext context, ProfileProvider provider) {
    final l10n = context.l10n;
    final Map<String, String> goalLabels = {
      'muscle': l10n.goalMuscle,
      'fat-loss': l10n.goalFatLoss,
      'strength': l10n.goalStrength,
      'endurance': l10n.goalEndurance,
    };

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF18181B).withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.border.withValues(alpha: 0.8)),
      ),
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.authGoalsLabel,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          ...goalLabels.entries.map((entry) {
            final isSelected = provider.editingFitnessGoal == entry.key;
            return GestureDetector(
              onTap: provider.isEditing ? () => provider.updateField('fitnessGoal', entry.key) : null,
              child: Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppTheme.primary.withValues(alpha: 0.15)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected
                        ? AppTheme.primary
                        : AppTheme.border.withValues(alpha: 0.5),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
                      color: isSelected ? AppTheme.primary : Colors.grey,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      entry.value,
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.white70,
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, ProfileProvider provider) {
    final l10n = context.l10n;
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed:
                provider.isSaving ? null : () => provider.setEditing(false),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white70,
              side: const BorderSide(color: AppTheme.border),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: Text(l10n.commonCancel),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: ElevatedButton(
            onPressed: provider.isSaving
                ? null
                : () async {
                    final success = await provider.saveProfile();
                    if (success && context.mounted) {
                      final authUser = context.read<AuthProvider>().user;
                      final isCoach = authUser?.role?.name == 'coach';
                      if (authUser != null) {
                        provider.fetchProfile(authUser.id, isCoach, authProvider: context.read<AuthProvider>());
                      }
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(l10n.profileChangesSavedSuccess),
                          backgroundColor: const Color(0xFF10B981),
                        ),
                      );
                    } else if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(l10n.profileSaveError),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: provider.isSaving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : Text(
                    l10n.exerciseFormSaveChanges,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
          ),
        ),
      ],
    );
  }


  Widget _buildStatDivider() {
    return Container(
      width: 1,
      height: 24,
      color: AppTheme.border.withValues(alpha: 0.5),
    );
  }

  Widget _buildCoachKpisRow(BuildContext context, ProfileProvider provider) {
    final l10n = context.l10n;
    final activeStudents = provider.coachActiveStudents;
    final totalRoutines = provider.coachTotalRoutines;
    final rating = provider.coachAverageRating;
    final expYears = provider.coachExperienceYears;

    final ratingStr = rating > 0 ? rating.toStringAsFixed(1) : 'N/A';
    final expStr = l10n.profileYearsCount(expYears);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF18181B).withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppTheme.border.withValues(alpha: 0.6)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildCoachKpiItem(Icons.group_outlined, l10n.profileCoachKpiStudents, '$activeStudents'),
          _buildStatDivider(),
          _buildCoachKpiItem(Icons.fitness_center_outlined, l10n.profileCoachKpiRoutines, '$totalRoutines'),
          _buildStatDivider(),
          _buildCoachKpiItem(Icons.star_rounded, l10n.profileCoachKpiRating, ratingStr),
          _buildStatDivider(),
          _buildCoachKpiItem(Icons.workspace_premium_outlined, l10n.profileCoachKpiExp, expStr),
        ],
      ),
    );
  }

  Widget _buildCoachKpiItem(IconData icon, String label, String value) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: AppTheme.primaryGlow),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 1),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: Colors.white54,
          ),
        ),
      ],
    );
  }

  Widget _buildMobileSegmentedTabs({
    required List<String> tabs,
    required int selectedIndex,
    required ValueChanged<int> onTabSelected,
  }) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFF18181B).withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.border.withValues(alpha: 0.8)),
      ),
      child: Row(
        children: List.generate(tabs.length, (index) {
          final isSelected = selectedIndex == index;
          return Expanded(
            child: GestureDetector(
              onTap: () => onTabSelected(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? AppTheme.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: AppTheme.primary.withValues(alpha: 0.35),
                            blurRadius: 10,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                alignment: Alignment.center,
                child: Text(
                  tabs[index],
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                    color: isSelected ? Colors.white : Colors.white60,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildCoachAccountCard(BuildContext context, ProfileProvider provider, dynamic authUser) {
    final l10n = context.l10n;
    final localeProvider = context.watch<LocaleProvider>();
    String roleDisplay = provider.isCoach ? l10n.profileRoleCoach : l10n.profileRoleStudent;
    final r = authUser?.role?.toString().toLowerCase();
    if (r != null) {
      if (r.contains('coach')) {
        roleDisplay = l10n.profileRoleCoach;
      } else if (r.contains('student') || r.contains('alumno')) {
        roleDisplay = l10n.profileRoleStudent;
      }
    }

    final currentLangLabel = localeProvider.locale == null
        ? l10n.languageAuto
        : (localeProvider.locale!.languageCode == 'es'
            ? l10n.languageSpanish
            : l10n.languageEnglish);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF18181B).withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.border.withValues(alpha: 0.8)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.shield_outlined, color: AppTheme.primaryGlow, size: 20),
              const SizedBox(width: 8),
              Text(
                l10n.profileAccountSecurity,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildAccountInfoRow(l10n.profileUserRole, roleDisplay),
          const SizedBox(height: 16),
          _buildAccountActionTile(
            icon: Icons.language_rounded,
            title: l10n.languageTitle,
            subtitle: currentLangLabel,
            onTap: () => _showLanguageDialog(context),
          ),
          const SizedBox(height: 12),
          _buildAccountActionTile(
            icon: Icons.workspace_premium_outlined,
            title: l10n.profileMember,
            subtitle: l10n.profileMemberSubtitle,
            onTap: () => _showComingSoonDialog(context),
          ),
          const SizedBox(height: 12),
          _buildAccountActionTile(
            icon: Icons.bug_report_outlined,
            title: l10n.profileSupport,
            subtitle: l10n.profileSupportSubtitle,
            onTap: () => context.push('/support?mode=ticket'),
          ),
          const SizedBox(height: 12),
          _buildAccountActionTile(
            icon: Icons.description_outlined,
            title: l10n.profileTerms,
            subtitle: l10n.profileTermsSubtitle,
            onTap: () => context.push('/terms'),
          ),
          const SizedBox(height: 12),
          _buildAccountActionTile(
            icon: Icons.delete_outline_rounded,
            iconColor: Colors.redAccent,
            title: l10n.profileDeleteAccount,
            subtitle: l10n.profileDeleteAccountSubtitle,
            onTap: () => context.push('/support?mode=delete'),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: TextButton.icon(
              icon: const Icon(Icons.logout_rounded, size: 18, color: Colors.redAccent),
              label: Text(l10n.profileLogout, style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
              onPressed: () async {
                await context.read<AuthProvider>().logout();
                if (context.mounted) {
                  context.go('/login');
                }
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.red.withValues(alpha: 0.1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: Colors.redAccent.withValues(alpha: 0.3)),
                ),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    final localeProvider = context.read<LocaleProvider>();
    final userId = context.read<AuthProvider>().user?.id;
    final l10n = context.l10n;
    final currentCode = localeProvider.locale?.languageCode;

    showDialog(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: const Color(0xFF18181B),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: AppTheme.border.withValues(alpha: 0.8)),
        ),
        title: Row(
          children: [
            const Icon(Icons.language_rounded, color: AppTheme.primaryGlow, size: 22),
            const SizedBox(width: 8),
            Text(
              l10n.languageDialogTitle,
              style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildLanguageOption(
              title: l10n.languageAuto,
              subtitle: l10n.languageAutoSubtitle,
              selected: currentCode == null,
              onTap: () {
                localeProvider.setLocale(null, userId: userId);
                Navigator.pop(dialogCtx);
              },
            ),
            const SizedBox(height: 8),
            _buildLanguageOption(
              title: l10n.languageSpanish,
              selected: currentCode == 'es',
              onTap: () {
                localeProvider.setLocale(const Locale('es'), userId: userId);
                Navigator.pop(dialogCtx);
              },
            ),
            const SizedBox(height: 8),
            _buildLanguageOption(
              title: l10n.languageEnglish,
              selected: currentCode == 'en',
              onTap: () {
                localeProvider.setLocale(const Locale('en'), userId: userId);
                Navigator.pop(dialogCtx);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageOption({
    required String title,
    String? subtitle,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: selected
              ? AppTheme.primary.withValues(alpha: 0.16)
              : const Color(0xFF27272A).withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected
                ? AppTheme.primary.withValues(alpha: 0.7)
                : AppTheme.border.withValues(alpha: 0.6),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(color: Colors.white54, fontSize: 11),
                    ),
                  ],
                ],
              ),
            ),
            if (selected)
              const Icon(Icons.check_circle_rounded, color: AppTheme.primaryGlow, size: 20),
          ],
        ),
      ),
    );
  }

  void _showComingSoonDialog(BuildContext context) {
    final l10n = context.l10n;
    showDialog(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: const Color(0xFF18181B),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: AppTheme.border.withValues(alpha: 0.8)),
        ),
        title: Row(
          children: [
            const Icon(Icons.workspace_premium_outlined, color: AppTheme.primaryGlow, size: 22),
            const SizedBox(width: 8),
            Text(
              l10n.profileMember,
              style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: Text(
          l10n.commonComingSoon,
          style: const TextStyle(color: Colors.white70, fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx),
            child: Text(
              l10n.commonUnderstood,
              style: const TextStyle(color: AppTheme.primaryGlow, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountActionTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    Color iconColor = AppTheme.primaryGlow,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF27272A).withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.border.withValues(alpha: 0.6)),
        ),
        child: Row(
          children: [
            Icon(icon, color: iconColor, size: 18),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(color: Colors.white54, fontSize: 11),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey, size: 14),
          ],
        ),
      ),
    );
  }

  Widget _buildAccountInfoRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(color: Colors.white54, fontSize: 13)),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13)),
      ],
    );
  }

  void _showAvatarOptions(BuildContext context, ProfileProvider provider) {
    final l10n = context.l10n;
    final hasAvatar = provider.profilePictureKey != null && provider.profilePictureKey!.isNotEmpty;

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF18181B),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (bottomSheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.profilePhotoSheetTitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),
                ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.primary.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.photo_library_rounded, color: AppTheme.primaryGlow),
                  ),
                  title: Text(l10n.profileChooseGallery, style: const TextStyle(color: Colors.white)),
                  onTap: () {
                    Navigator.pop(bottomSheetContext);
                    _pickAndUploadProfileImage(context, provider, ImageSource.gallery);
                  },
                ),
                ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.primary.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.camera_alt_rounded, color: AppTheme.primaryGlow),
                  ),
                  title: Text(l10n.profileTakePhoto, style: const TextStyle(color: Colors.white)),
                  onTap: () {
                    Navigator.pop(bottomSheetContext);
                    _pickAndUploadProfileImage(context, provider, ImageSource.camera);
                  },
                ),
                if (hasAvatar) ...[
                  const Divider(color: Colors.white12, height: 16),
                  ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.red.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent),
                    ),
                    title: Text(l10n.profileDeleteCurrentPhoto, style: const TextStyle(color: Colors.redAccent)),
                    onTap: () {
                      Navigator.pop(bottomSheetContext);
                      _removeProfileImage(context, provider);
                    },
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _pickAndUploadProfileImage(
    BuildContext context,
    ProfileProvider provider,
    ImageSource source,
  ) async {
    final l10n = context.l10n;
    final auth = context.read<AuthProvider>();
    final userId = auth.user?.id;
    if (userId == null) return;

    final prevKey = provider.profilePictureKey;
    final prevUrl = provider.profilePictureUrl;

    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(
        source: source,
        maxWidth: 1000,
        maxHeight: 1000,
        imageQuality: 85,
      );
      if (picked == null) return;

      final bytes = await picked.readAsBytes();
      final localBase64 = 'data:image/jpeg;base64,${base64Encode(bytes)}';

      // ⚡ ACTUALIZACIÓN VISUAL INSTANTÁNEA (0 ms)
      provider.updateProfilePicture(localBase64, localBase64);
      auth.updateProfilePicture(localBase64, localBase64);

      if (context.mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                ),
                const SizedBox(width: 12),
                Text(l10n.profileSavingPhotoCloud),
              ],
            ),
            backgroundColor: const Color(0xFF27272A),
            duration: const Duration(seconds: 15),
          ),
        );
      }

      final fileName = picked.name.isNotEmpty ? picked.name : 'avatar_${DateTime.now().millisecondsSinceEpoch}.jpg';

      // 1. Obtener URL presignada de Cloudflare R2
      final presign = await StorageService.getPresignedProfileUrl(
        userId: userId,
        fileName: fileName,
        contentType: 'image/jpeg',
      );

      final uploadUrl = presign['uploadUrl'] as String;
      final key = presign['key'] as String;

      // 2. Subida binaria a Cloudflare R2
      await StorageService.uploadBytesToPresignedUrl(
        uploadUrl: uploadUrl,
        bytes: bytes,
        contentType: 'image/jpeg',
      );

      // 3. Persistir key en base de datos
      await UserService.updateProfilePictures(
        userId,
        profilePicture: key,
        bannerPicture: provider.bannerPictureKey,
      );

      // 4. Limpiar caché de imagen e inyectar cache-buster para actualización definitiva
      PaintingBinding.instance.imageCache.clear();
      PaintingBinding.instance.imageCache.clearLiveImages();

      final serveUrl = StorageService.getServeUrl(key);
      final cacheBusterUrl = '$serveUrl&t=${DateTime.now().millisecondsSinceEpoch}';

      await auth.updateProfilePicture(key, cacheBusterUrl);
      provider.updateProfilePicture(key, cacheBusterUrl);

      if (context.mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.profilePhotoUpdatedSuccess),
            backgroundColor: const Color(0xFF10B981),
          ),
        );
      }
    } catch (e) {
      // Revertir si falló la subida
      provider.updateProfilePicture(prevKey, prevUrl);
      auth.updateProfilePicture(prevKey ?? '', prevUrl);

      if (context.mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.profilePhotoUploadError),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _removeProfileImage(
    BuildContext context,
    ProfileProvider provider,
  ) async {
    final l10n = context.l10n;
    final auth = context.read<AuthProvider>();
    final userId = auth.user?.id;
    if (userId == null) return;

    try {
      await UserService.updateProfilePictures(
        userId,
        profilePicture: null,
        bannerPicture: provider.bannerPictureKey,
      );

      await auth.updateProfilePicture('', null);
      provider.updateProfilePicture(null, null);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.profilePhotoDeleted),
            backgroundColor: AppTheme.primary,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.profilePhotoDeleteError),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _showBannerOptions(BuildContext context, ProfileProvider provider) {
    final l10n = context.l10n;
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF18181B),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (bottomSheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.profileBannerSheetTitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),
                ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.primary.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.photo_library_rounded, color: AppTheme.primaryGlow),
                  ),
                  title: Text(l10n.profileChooseGallery, style: const TextStyle(color: Colors.white)),
                  onTap: () {
                    Navigator.pop(bottomSheetContext);
                    _pickAndUploadBannerImage(context, provider, ImageSource.gallery);
                  },
                ),
                ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.primary.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.camera_alt_rounded, color: AppTheme.primaryGlow),
                  ),
                  title: Text(l10n.profileTakePhoto, style: const TextStyle(color: Colors.white)),
                  onTap: () {
                    Navigator.pop(bottomSheetContext);
                    _pickAndUploadBannerImage(context, provider, ImageSource.camera);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _pickAndUploadBannerImage(
    BuildContext context,
    ProfileProvider provider,
    ImageSource source,
  ) async {
    final l10n = context.l10n;
    final auth = context.read<AuthProvider>();
    final userId = auth.user?.id;
    final trainerId = auth.user?.coachId ?? auth.user?.id ?? 1;
    if (userId == null) return;

    final prevKey = provider.bannerPictureKey;
    final prevUrl = provider.bannerPictureUrl;

    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(
        source: source,
        maxWidth: 1600,
        maxHeight: 900,
        imageQuality: 85,
      );
      if (picked == null) return;

      final bytes = await picked.readAsBytes();
      final localBase64 = 'data:image/jpeg;base64,${base64Encode(bytes)}';

      // ⚡ ACTUALIZACIÓN VISUAL INSTANTÁNEA (0 ms)
      provider.updateBannerPicture(localBase64, localBase64);
      auth.updateBannerPicture(localBase64, localBase64);

      if (context.mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                ),
                const SizedBox(width: 12),
                Text(l10n.profileSavingBannerCloud),
              ],
            ),
            backgroundColor: const Color(0xFF27272A),
            duration: const Duration(seconds: 15),
          ),
        );
      }

      final fileName = picked.name.isNotEmpty ? picked.name : 'banner_${DateTime.now().millisecondsSinceEpoch}.jpg';

      // 1. Obtener URL presignada para banner
      final presign = await StorageService.getPresignedBannerUrl(
        trainerId: trainerId,
        fileName: fileName,
        contentType: 'image/jpeg',
      );

      final uploadUrl = presign['uploadUrl'] as String;
      final key = presign['key'] as String;

      // 2. Subida binaria directa a Cloudflare R2
      await StorageService.uploadBytesToPresignedUrl(
        uploadUrl: uploadUrl,
        bytes: bytes,
        contentType: 'image/jpeg',
      );

      // 3. Persistir key en base de datos inmediatamente
      await UserService.updateProfilePictures(
        userId,
        profilePicture: provider.profilePictureKey,
        bannerPicture: key,
      );

      // 4. Limpiar caché de imagen e inyectar cache-buster para actualización definitiva
      PaintingBinding.instance.imageCache.clear();
      PaintingBinding.instance.imageCache.clearLiveImages();

      final serveUrl = StorageService.getServeUrl(key);
      final cacheBusterUrl = '$serveUrl&t=${DateTime.now().millisecondsSinceEpoch}';

      await auth.updateBannerPicture(key, cacheBusterUrl);
      provider.updateBannerPicture(key, cacheBusterUrl);

      if (context.mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.profileBannerUpdatedSuccess),
            backgroundColor: const Color(0xFF10B981),
          ),
        );
      }
    } catch (e) {
      // Revertir si falló la subida
      provider.updateBannerPicture(prevKey, prevUrl);
      auth.updateBannerPicture(prevKey ?? '', prevUrl);

      if (context.mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.profileBannerUploadError('$e')),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _removeBanner(
    BuildContext context,
    ProfileProvider provider,
  ) async {
    final l10n = context.l10n;
    final auth = context.read<AuthProvider>();
    final userId = auth.user?.id;
    if (userId == null) return;

    try {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                ),
                const SizedBox(width: 12),
                Text(l10n.profileRemovingBanner),
              ],
            ),
            backgroundColor: const Color(0xFF27272A),
            duration: const Duration(seconds: 5),
          ),
        );
      }

      await UserService.updateProfilePictures(
        userId,
        profilePicture: provider.profilePictureKey,
        bannerPicture: null,
      );

      await auth.updateBannerPicture('', null);
      provider.removeBanner();

      if (context.mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.profileBannerRemovedSuccess),
            backgroundColor: AppTheme.primary,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.profileBannerRemoveError),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

}

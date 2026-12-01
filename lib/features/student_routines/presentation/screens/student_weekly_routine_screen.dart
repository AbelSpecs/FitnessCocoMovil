import 'package:pyrosfitmovil/core/widgets/pyros_pull_to_refresh.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:showcaseview/showcaseview.dart';
import 'package:intl/intl.dart';
import 'package:pyrosfitmovil/core/extensions/l10n_extension.dart';
import 'package:pyrosfitmovil/core/services/tutorial_service.dart';
import 'package:pyrosfitmovil/core/widgets/pyros_showcase.dart';
import 'package:pyrosfitmovil/features/release_notes/services/release_notes_service.dart';
import 'package:pyrosfitmovil/theme/app_theme.dart';
import 'package:pyrosfitmovil/features/student_routines/presentation/providers/student_routines_provider.dart';

class StudentWeeklyRoutineScreen extends StatefulWidget {
  final int studentId;
  const StudentWeeklyRoutineScreen({super.key, required this.studentId});

  @override
  State<StudentWeeklyRoutineScreen> createState() => _StudentWeeklyRoutineScreenState();
}

class _StudentWeeklyRoutineScreenState extends State<StudentWeeklyRoutineScreen> {
  late PageController _pageController;
  DateTime _currentWeekStart = DateTime.now();

  // Claves globales para los pasos del tour en la rutina semanal
  final GlobalKey _weekNavTourKey = GlobalKey();
  final GlobalKey _programHeaderTourKey = GlobalKey();
  final GlobalKey _dayGridTourKey = GlobalKey();

  late final ShowcaseView _showcaseView;
  bool _tourChecked = false;
  VoidCallback? _whatsNewListener;

  @override
  void initState() {
    super.initState();
    _showcaseView = ShowcaseView.register(
      scope: 'weekly_routine_tour',
      enableAutoScroll: true,
      skipIfTargetNotPresent: true,
      blurValue: 1.5,
      onFinish: () {
        TutorialService.instance.markTutorialCompleted(TutorialService.studentWeeklyRoutineTour);
      },
      onDismiss: (_) {
        TutorialService.instance.markTutorialCompleted(TutorialService.studentWeeklyRoutineTour);
      },
    );
    // Empezamos en la página 500 (centro) para simular scroll infinito
    _pageController = PageController(initialPage: 500);
    _currentWeekStart = _getStartOfWeek(DateTime.now());
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadWeek(_currentWeekStart);
    });
  }

  @override
  void dispose() {
    if (_whatsNewListener != null) {
      ReleaseNotesService.instance.isWhatsNewOpen.removeListener(_whatsNewListener!);
      _whatsNewListener = null;
    }
    _showcaseView.unregister();
    _pageController.dispose();
    super.dispose();
  }

  void _startWeeklyTour() {
    if (!mounted || ReleaseNotesService.instance.isWhatsNewShowing) return;
    _showcaseView.startShowCase([
      _weekNavTourKey,
      _programHeaderTourKey,
      _dayGridTourKey,
    ]);
  }

  void _checkAndStartTour(StudentRoutinesProvider provider) async {
    if (_tourChecked || provider.isLoading) return;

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
            if (mounted && !provider.isLoading) {
              _startTourIfEligible(provider);
            }
          });
        }
      };
      releaseNotesService.isWhatsNewOpen.addListener(_whatsNewListener!);
      return;
    }

    _startTourIfEligible(provider);
  }

  void _startTourIfEligible(StudentRoutinesProvider provider) async {
    if (_tourChecked || provider.isLoading || ReleaseNotesService.instance.isWhatsNewShowing) return;
    _tourChecked = true;
    final shouldShow = await TutorialService.instance.shouldShowTutorial(TutorialService.studentWeeklyRoutineTour);
    if (shouldShow && mounted && !provider.isLoading) {
      TutorialService.instance.markTutorialStarted(TutorialService.studentWeeklyRoutineTour);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !provider.isLoading) {
          _startWeeklyTour();
        }
      });
    }
  }

  DateTime _getStartOfWeek(DateTime date) {
    // 0 = Sunday en web, pero en Dart DateTime.monday es 1 y sunday es 7.
    // Ajustaremos para que la semana empiece en Domingo.
    int daysToSubtract = date.weekday == DateTime.sunday ? 0 : date.weekday;
    return date.subtract(Duration(days: daysToSubtract));
  }

  void _loadWeek(DateTime startOfWeek) {
    final endOfWeek = startOfWeek.add(const Duration(days: 6));
    final provider = context.read<StudentRoutinesProvider>();
    
    provider.fetchWeeklyExercises(
      widget.studentId,
      DateFormat('yyyy-MM-dd').format(startOfWeek),
      DateFormat('yyyy-MM-dd').format(endOfWeek),
    );
  }

  void _onPageChanged(int page) {
    // 500 es el punto de partida (semana actual)
    final diff = page - 500;
    final newStart = _getStartOfWeek(DateTime.now()).add(Duration(days: diff * 7));
    setState(() {
      _currentWeekStart = newStart;
    });
    _loadWeek(newStart);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final localeCode = Localizations.localeOf(context).languageCode;
    final provider = context.watch<StudentRoutinesProvider>();
    final theme = Theme.of(context);
    final isTodayWeek = _getStartOfWeek(DateTime.now()).isAtSameMomentAs(_currentWeekStart);

    if (!provider.isLoading) {
      _checkAndStartTour(provider);
    }

    return context.pyrosStyles.buildMeshBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false, // Es el root del tab
        title: PyrosShowcase(
          scope: 'weekly_routine_tour',
          showcaseKey: _weekNavTourKey,
          title: l10n.weeklyRoutineTourNavTitle,
          description: l10n.weeklyRoutineTourNavDesc,
          hasNext: true,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left),
                onPressed: () {
                  _pageController.previousPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
              ),
              Text(
                isTodayWeek
                    ? l10n.weeklyRoutineThisWeek
                    : l10n.weeklyRoutineWeekOf(
                        DateFormat('d MMM', localeCode).format(_currentWeekStart),
                      ),
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                onPressed: () {
                  _pageController.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline_rounded, color: AppTheme.primaryGlow, size: 20),
            tooltip: l10n.weeklyRoutineTourTooltip,
            onPressed: () {
              if (ReleaseNotesService.instance.isWhatsNewShowing) return;
              _startWeeklyTour();
            },
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: PyrosShowcase(
              scope: 'weekly_routine_tour',
              showcaseKey: _programHeaderTourKey,
              title: l10n.weeklyRoutineTourProgramTitle,
              description: l10n.weeklyRoutineTourProgramDesc,
              hasNext: true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.weeklyRoutineProgramTag,
                    style: const TextStyle(
                      fontSize: 10,
                      letterSpacing: 3.0,
                      color: AppTheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.weeklyRoutineTitle,
                    style: const TextStyle(
                      fontFamily: 'BebasNeue',
                      fontSize: 32,
                      letterSpacing: 1,
                      wordSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.weeklyRoutineSubtitle,
                    style: TextStyle(color: theme.colorScheme.onSurfaceVariant, fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          // PageView Slider
          Expanded(
            child: PyrosShowcase(
              scope: 'weekly_routine_tour',
              showcaseKey: _dayGridTourKey,
              title: l10n.weeklyRoutineTourGridTitle,
              description: l10n.weeklyRoutineTourGridDesc,
              hasNext: false,
              finishButtonText: l10n.commonUnderstood,
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: _onPageChanged,
                itemBuilder: (context, index) {
                  if (provider.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  return PyrosPullToRefresh(
                    onRefresh: () async => _loadWeek(_currentWeekStart),
                    child: _buildWeekGrid(context, provider, theme),
                  );
                },
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }

  Widget _buildWeekGrid(BuildContext context, StudentRoutinesProvider provider, ThemeData theme) {
    final l10n = context.l10n;
    final localeCode = Localizations.localeOf(context).languageCode;
    // Construir la lista de 7 días
    final days = List.generate(7, (index) {
      final date = _currentWeekStart.add(Duration(days: index));
      final dateString = DateFormat('yyyy-MM-dd').format(date);
      final isToday = DateFormat('yyyy-MM-dd').format(DateTime.now()) == dateString;
      
      final dayExercises = provider.weeklyExercises.where((ex) => ex.scheduledDate.startsWith(dateString)).toList();
      final isRest = dayExercises.isEmpty;
      final isCompleted = dayExercises.isNotEmpty && dayExercises.every((ex) => ex.isCompleted);
      final muscleGroup = isRest ? l10n.dashboardRestDay : dayExercises.first.muscleGroupName;
      final dayShort = DateFormat('E', localeCode).format(date).substring(0, 1).toUpperCase();
      final dayName = DateFormat('EEEE', localeCode).format(date);

      return _buildDayCard(
        context: context,
        date: date,
        dateString: dateString,
        isToday: isToday,
        isRest: isRest,
        isCompleted: isCompleted,
        muscleGroup: muscleGroup,
        dayShort: dayShort,
        dayName: dayName,
        exerciseCount: dayExercises.length,
        theme: theme,
      );
    });

    return GridView.count(
      physics: const AlwaysScrollableScrollPhysics(),
      crossAxisCount: 2,
      padding: const EdgeInsets.all(16),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 0.85,
      children: days,
    );
  }

  Widget _buildDayCard({
    required BuildContext context,
    required DateTime date,
    required String dateString,
    required bool isToday,
    required bool isRest,
    required bool isCompleted,
    required String muscleGroup,
    required String dayShort,
    required String dayName,
    required int exerciseCount,
    required ThemeData theme,
  }) {
    final l10n = context.l10n;
    return GestureDetector(
      onTap: () {
        context.go('/rutina/${widget.studentId}/$dateString');
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isToday ? null : AppTheme.card.withValues(alpha: 0.15),
          gradient: isToday
              ? const LinearGradient(
                  colors: [AppTheme.primary, Color(0xFFC2410C)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isToday ? AppTheme.primary : AppTheme.border.withValues(alpha: 0.2),
          ),
          boxShadow: isToday
              ? [
                  BoxShadow(
                    color: AppTheme.primary.withValues(alpha: 0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  )
                ]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isToday ? l10n.commonTodayUpper : dayName.toUpperCase(),
                      style: TextStyle(
                        fontSize: 10,
                        letterSpacing: 2.0,
                        color: isToday ? Colors.white70 : Colors.white54,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      dayShort,
                      style: const TextStyle(
                        fontFamily: 'BebasNeue',
                        fontSize: 40,
                        color: Colors.white,
                        height: 1.0,
                      ),
                    ),
                  ],
                ),
                Icon(
                  Icons.chevron_right,
                  color: isToday ? Colors.white54 : Colors.white24,
                ),
              ],
            ),
            const Spacer(),
            Text(
              muscleGroup,
              style: const TextStyle(
                fontFamily: 'BebasNeue',
                fontSize: 24,
                color: Colors.white,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),
            if (isRest)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isToday ? Colors.white24 : AppTheme.border,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  l10n.dashboardRestDay,
                  style: TextStyle(
                    fontSize: 12,
                    color: isToday ? Colors.white : Colors.white70,
                  ),
                ),
              )
            else
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.fitness_center,
                        size: 12,
                        color: isToday ? Colors.white70 : Colors.white54,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        l10n.weeklyRoutineExercisesShort(exerciseCount),
                        style: TextStyle(
                          fontSize: 12,
                          color: isToday ? Colors.white70 : Colors.white54,
                        ),
                      ),
                    ],
                  ),
                  if (isCompleted)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981).withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: const Color(0xFF10B981).withValues(alpha: 0.4),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.check_circle,
                            size: 10,
                            color: Color(0xFF34D399),
                          ),
                          const SizedBox(width: 3),
                          Text(
                            l10n.commonDone,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF34D399),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

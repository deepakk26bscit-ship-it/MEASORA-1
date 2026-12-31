import 'package:material_ui/material_ui.dart';

import 'core/constants/app_constants.dart';
import 'core/l10n/app_strings.dart';
import 'providers/measora_controller.dart';
import 'routes/app_routes.dart';
import 'screens/compare_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/global_search_screen.dart';
import 'screens/history_screen.dart';
import 'screens/learn_screen.dart';
import 'screens/measure_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

class MeasoraApp extends StatefulWidget {
  const MeasoraApp({
    super.key,
    this.controller,
    this.showSplash = true,
    this.showOnboarding,
  });

  final MeasoraController? controller;
  final bool showSplash;
  final bool? showOnboarding;

  @override
  State<MeasoraApp> createState() => _MeasoraAppState();
}

class _MeasoraAppState extends State<MeasoraApp> {
  final _navigatorKey = GlobalKey<NavigatorState>();
  late final PageController _pageController;
  late final MeasoraController _controller;
  late final bool _ownsController;
  AppTab _currentTab = AppTab.home;
  late bool _isShowingSplash;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ?? MeasoraController();
    _pageController = PageController(initialPage: _currentTab.tabIndex);
    _isShowingSplash = widget.showSplash;
    _controller.initialize();
  }

  @override
  void dispose() {
    _pageController.dispose();
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _goToTab(AppTab tab) {
    if (_currentTab == tab) return;
    setState(() => _currentTab = tab);
    if (_pageController.hasClients) {
      _pageController.animateToPage(
        tab.tabIndex,
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _openMeasure() {
    _navigatorKey.currentState?.push(
      MaterialPageRoute<void>(
        builder: (_) => MeasureScreen(controller: _controller),
      ),
    );
  }

  void _openSettings() {
    _navigatorKey.currentState?.push(
      MaterialPageRoute<void>(
        builder: (_) => SettingsScreen(controller: _controller),
      ),
    );
  }

  void _openGlobalSearch() {
    _navigatorKey.currentState?.push(
      MaterialPageRoute<void>(
        builder: (_) => GlobalSearchScreen(
          controller: _controller,
          onLogMeasurement: _openMeasure,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        final pages = <Widget>[
          DashboardScreen(
            controller: _controller,
            onStartMeasure: _openMeasure,
            onOpenSaved: () => _goToTab(AppTab.saved),
            onOpenSearch: _openGlobalSearch,
            onOpenSettings: _openSettings,
          ),
          ExploreScreen(
            controller: _controller,
            onStartMeasure: _openMeasure,
          ),
          CompareScreen(controller: _controller),
          LearnScreen(controller: _controller),
          HistoryScreen(
            controller: _controller,
            onStartMeasure: _openMeasure,
          ),
        ];

        final strings = AppStrings.of(_controller.languageCode);

        final shell = Scaffold(
          body: PageView(
            controller: _pageController,
            physics: const BouncingScrollPhysics(),
            onPageChanged: (index) {
              final next = AppTab.values[index];
              if (next != _currentTab) {
                setState(() => _currentTab = next);
              }
            },
            children: pages,
          ),
          bottomNavigationBar: NavigationBar(
            animationDuration: const Duration(milliseconds: 350),
            selectedIndex: _currentTab.tabIndex,
            onDestinationSelected: (index) => _goToTab(AppTab.values[index]),
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.home_outlined),
                selectedIcon: const Icon(Icons.home_rounded),
                label: strings.navHome,
              ),
              NavigationDestination(
                icon: const Icon(Icons.explore_outlined),
                selectedIcon: const Icon(Icons.explore_rounded),
                label: strings.navExplore,
              ),
              NavigationDestination(
                icon: const Icon(Icons.compare_arrows_outlined),
                selectedIcon: const Icon(Icons.compare_arrows_rounded),
                label: strings.navCompare,
              ),
              NavigationDestination(
                icon: const Icon(Icons.menu_book_outlined),
                selectedIcon: const Icon(Icons.menu_book_rounded),
                label: strings.navLearn,
              ),
              NavigationDestination(
                icon: const Icon(Icons.bookmark_border_rounded),
                selectedIcon: const Icon(Icons.bookmark_rounded),
                label: strings.navSaved,
              ),
            ],
          ),
        );

        final shouldShowOnboarding = widget.showOnboarding ??
            !_controller.hasCompletedOnboarding;

        final Widget activeHome;
        if (_isShowingSplash) {
          activeHome = SplashScreen(
            key: const ValueKey('splash'),
            onFinished: () => setState(() => _isShowingSplash = false),
          );
        } else if (shouldShowOnboarding) {
          activeHome = OnboardingScreen(
            key: const ValueKey('onboarding'),
            onComplete: () => _controller.completeOnboarding(),
          );
        } else {
          activeHome = KeyedSubtree(
            key: const ValueKey('shell'),
            child: shell,
          );
        }

        final palette = AppAccentPalette.fromId(_controller.accentThemeId);

        return MaterialApp(
          navigatorKey: _navigatorKey,
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightFor(palette),
          darkTheme: AppTheme.darkFor(palette),
          themeMode: _controller.themeMode,
          home: AnimatedSwitcher(
            duration: const Duration(milliseconds: 350),
            child: activeHome,
          ),
        );
      },
    );
  }
}

import 'package:material_ui/material_ui.dart';

import 'core/constants/app_constants.dart';
import 'providers/measora_controller.dart';
import 'routes/app_routes.dart';
import 'screens/dashboard_screen.dart';
import 'screens/history_screen.dart';
import 'screens/measure_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

class MeasoraApp extends StatefulWidget {
  const MeasoraApp({
    super.key,
    this.controller,
    this.showSplash = true,
  });

  final MeasoraController? controller;
  final bool showSplash;

  @override
  State<MeasoraApp> createState() => _MeasoraAppState();
}

class _MeasoraAppState extends State<MeasoraApp> {
  late final MeasoraController _controller;
  late final bool _ownsController;
  AppTab _currentTab = AppTab.home;
  late bool _isShowingSplash;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ?? MeasoraController();
    _isShowingSplash = widget.showSplash;
    _controller.initialize();
  }

  @override
  void dispose() {
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _goToTab(AppTab tab) {
    setState(() => _currentTab = tab);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        final pages = <Widget>[
          DashboardScreen(
            controller: _controller,
            onStartMeasure: () => _goToTab(AppTab.measure),
            onOpenHistory: () => _goToTab(AppTab.history),
          ),
          MeasureScreen(controller: _controller),
          HistoryScreen(
            controller: _controller,
            onStartMeasure: () => _goToTab(AppTab.measure),
          ),
          SettingsScreen(controller: _controller),
        ];

        final shell = Scaffold(
          body: IndexedStack(
            index: _currentTab.tabIndex,
            children: pages,
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _currentTab.tabIndex,
            onDestinationSelected: (index) => _goToTab(AppTab.values[index]),
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.straighten_outlined),
                selectedIcon: Icon(Icons.straighten),
                label: 'Measure',
              ),
              NavigationDestination(
                icon: Icon(Icons.history_outlined),
                selectedIcon: Icon(Icons.history),
                label: 'History',
              ),
              NavigationDestination(
                icon: Icon(Icons.settings_outlined),
                selectedIcon: Icon(Icons.settings),
                label: 'Settings',
              ),
            ],
          ),
        );

        return MaterialApp(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: _controller.themeMode,
          home: AnimatedSwitcher(
            duration: const Duration(milliseconds: 350),
            child: _isShowingSplash
                ? SplashScreen(
                    key: const ValueKey('splash'),
                    onFinished: () => setState(() => _isShowingSplash = false),
                  )
                : KeyedSubtree(
                    key: const ValueKey('shell'),
                    child: shell,
                  ),
          ),
        );
      },
    );
  }
}

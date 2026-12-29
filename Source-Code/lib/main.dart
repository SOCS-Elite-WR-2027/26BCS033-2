import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart';
import 'providers/app_state.dart';
import 'screens/encyclopedia_screen.dart';
import 'screens/first_aid_screen.dart';
import 'screens/history_reports_settings_screens.dart';
import 'screens/home_screen.dart';
import 'screens/identify_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/rescuers_screen.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final appState = AppState();
  await appState.init();
  runApp(SnakeSafeApp(state: appState));
}

class SnakeSafeApp extends StatelessWidget {
  const SnakeSafeApp({super.key, required this.state});
  final AppState state;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) {
        return MaterialApp(
          title: 'SnakeSafe',
          debugShowCheckedModeBanner: false,
          theme: SnakeSafeTheme.light(),
          darkTheme: SnakeSafeTheme.dark(),
          themeMode: state.themeMode,
          locale: Locale(state.languageCode),
          supportedLocales: const [Locale('en'), Locale('ta')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: MainNavigationShell(state: state),
        );
      },
    );
  }
}

class MainNavigationShell extends StatefulWidget {
  const MainNavigationShell({super.key, required this.state});
  final AppState state;

  @override
  State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
  int _index = 0;
  bool _showOnboarding = true;

  @override
  Widget build(BuildContext context) {
    if (_showOnboarding) {
      return OnboardingScreen(
        onContinue: () => setState(() => _showOnboarding = false),
      );
    }
    final s = AppStrings.of(context, widget.state.languageCode);
    final screens = [
      HomeScreen(
        state: widget.state,
        onNavigateTab: (i) => setState(() => _index = i),
      ),
      IdentifyScreen(state: widget.state),
      RescuersScreen(state: widget.state),
      EncyclopediaScreen(state: widget.state),
      SettingsScreen(state: widget.state),
    ];

    return Scaffold(
      body: IndexedStack(index: _index, children: screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: s.navHome,
          ),
          NavigationDestination(
            icon: const Icon(Icons.camera_alt_outlined),
            selectedIcon: const Icon(Icons.camera_alt),
            label: s.navIdentify,
          ),
          NavigationDestination(
            icon: const Icon(Icons.support_agent_outlined),
            selectedIcon: const Icon(Icons.support_agent),
            label: s.navRescuers,
          ),
          NavigationDestination(
            icon: const Icon(Icons.menu_book_outlined),
            selectedIcon: const Icon(Icons.menu_book),
            label: s.navEncyclopedia,
          ),
          NavigationDestination(
            icon: const Icon(Icons.settings_outlined),
            selectedIcon: const Icon(Icons.settings),
            label: s.settingsTitle,
          ),
        ],
      ),
    );
  }
}

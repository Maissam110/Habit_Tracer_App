import 'package:flutter/material.dart';
import 'services/storage_service.dart';
import 'services/notification_service.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/home_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/api_explore_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService.instance.init();
  await NotificationService.instance.init();
  runApp(const HabitPulseApp());
}

class HabitPulseApp extends StatefulWidget {
  const HabitPulseApp({super.key});

  @override
  State<HabitPulseApp> createState() => _HabitPulseAppState();
}

class _HabitPulseAppState extends State<HabitPulseApp> {
  bool _darkMode = StorageService.instance.getDarkMode();

  void _toggleTheme(bool isDark) {
    setState(() {
      _darkMode = isDark;
    });
    StorageService.instance.setDarkMode(isDark);
  }

  @override
  Widget build(BuildContext context) {
    final bool isLoggedIn = StorageService.instance.isLoggedIn();

    return MaterialApp(
      title: 'HabitPulse',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.light,
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
      themeMode: _darkMode ? ThemeMode.dark : ThemeMode.light,
      initialRoute: isLoggedIn ? '/home' : '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignUpScreen(),
        '/home': (context) => const HomeScreen(),
        '/settings': (context) => SettingsScreen(onThemeChanged: _toggleTheme),
        '/notifications': (context) => const NotificationsScreen(),
        '/api-explore': (context) => const ApiExploreScreen(),
      },
    );
  }
}

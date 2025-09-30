import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'providers/theme_provider.dart';
import 'utils/theme_data.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/home_screen.dart';
import 'screens/workouts_screen.dart';
import 'screens/progress_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/ai_workout_generator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // ELIMINA ESTA LÍNEA: _initializeNotifications();
  await dotenv.load(fileName: '.env');
  runApp(MyApp());
}

// ELIMINA ESTA FUNCIÓN COMPLETA:
// _initializeNotifications() async {
//   await NotificationService.initialize();
// }

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'IronProgress',
            theme: AppThemes.lightTheme,
            darkTheme: AppThemes.darkTheme,
            themeMode: themeProvider.themeMode,
            initialRoute: '/splash',
            routes: {
              '/splash': (context) => SplashScreen(),
              '/onboarding': (context) => OnboardingScreen(),
              '/home': (context) => HomeScreen(),
              '/workouts': (context) => WorkoutsScreen(),
              '/progress': (context) => ProgressScreen(),
              '/profile': (context) => ProfileScreen(),
              '/settings': (context) => SettingsScreen(),
              '/ai_generator': (context) => AIWorkoutGenerator(),
            },
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}
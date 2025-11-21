import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/welcome_screen.dart';
import 'screens/login_screen.dart';
import 'screens/user_type_screen.dart';
import 'screens/project_details_screen.dart';
import 'screens/main_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(const EcoSyncApp());
}

class EcoSyncApp extends StatelessWidget {
  const EcoSyncApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoSync',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF0A0E0D),
        primaryColor: const Color(0xFFC8FF3D),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFC8FF3D),
          brightness: Brightness.dark,
          surface: const Color(0xFF0A0E0D),
        ),
        useMaterial3: true,
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
            TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          },
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const WelcomeScreen(),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const UserTypeScreen(),
        '/user-type': (context) => const UserTypeScreen(),
        '/home': (context) => const MainScreen(),
        '/project-details': (context) => const ProjectDetailsScreen(
              projectId: 'default',
              projectName: 'Mangrove Restoration',
            ),
      },
    );
  }
}

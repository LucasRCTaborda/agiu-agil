import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/screens/login_screen.dart';
import 'features/home/screens/home_screen.dart';

/// Ponto de entrada da aplicação Agiu Ágil
class AgiuAgilApp extends StatefulWidget {
  const AgiuAgilApp({super.key});

  @override
  State<AgiuAgilApp> createState() => _AgiuAgilAppState();
}

class _AgiuAgilAppState extends State<AgiuAgilApp> {
  bool _isLoggedIn = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Agiu Ágil',
      debugShowCheckedModeBanner: false,

      // ── Temas ──────────────────────────────────
      theme:      AppTheme.light,
      darkTheme:  AppTheme.dark,
      themeMode:  ThemeMode.dark, // padrão escuro, conforme design

      // ── Rota inicial ───────────────────────────
      home: _isLoggedIn
        ? const HomeScreen()
        : LoginScreen(
            onLoginSuccess: () {
              setState(() => _isLoggedIn = true);
            },
          ),

      // ── Rotas nomeadas ─────────────────────────
      routes: {
        '/login': (_) => LoginScreen(
          onLoginSuccess: () {
            setState(() => _isLoggedIn = true);
            Navigator.of(context).pushReplacementNamed('/home');
          },
        ),
        '/home': (_) => const HomeScreen(),
        // '/projects': (_) => const ProjectsScreen(),
        // '/profile': (_) => const ProfileScreen(),
        // '/chat': (_) => const ChatScreen(),
      },
    );
  }
}

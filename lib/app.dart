import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'core/mock/mock_data.dart';
import 'core/models/user_model.dart';
import 'features/auth/screens/login_screen.dart';
import 'features/home/screens/manager_home_screen.dart';
import 'features/home/screens/student_home_screen.dart';

class AgiuAgilApp extends StatefulWidget {
  const AgiuAgilApp({super.key});

  @override
  State<AgiuAgilApp> createState() => _AgiuAgilAppState();
}

class _AgiuAgilAppState extends State<AgiuAgilApp> {
  bool _isLoggedIn = false;

  void _onLogin(User user) {
    MockSession.currentUser = user;
    setState(() => _isLoggedIn = true);
  }

  void _onLogout() {
    setState(() => _isLoggedIn = false);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Agiu Ágil',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.dark,
      home: _isLoggedIn ? _buildHome() : LoginScreen(onLogin: _onLogin),
    );
  }

  Widget _buildHome() {
    final user = MockSession.currentUser;
    if (user.role == UserRole.student) {
      return StudentHomeScreen(onLogout: _onLogout);
    }
    return ManagerHomeScreen(onLogout: _onLogout);
  }
}

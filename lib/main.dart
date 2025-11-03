import 'package:flutter/material.dart';
import 'screens/auth/login_screen.dart';
import 'screens/main_wrapper.dart';
import 'models/user_model.dart';
import 'utils/colors.dart';

void main() {
  runApp(const AttendanceApp());
}

class AttendanceApp extends StatefulWidget {
  const AttendanceApp({super.key});

  @override
  State<AttendanceApp> createState() => _AttendanceAppState();
}

class _AttendanceAppState extends State<AttendanceApp> {
  bool _isLoggedIn = false;
  UserModel? _currentUser;

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  // 🔹 Simulasi pengecekan login
  void _checkLoginStatus() async {
    // TODO: nanti ganti dengan SharedPreferences / API logic
    await Future.delayed(const Duration(seconds: 1)); // simulasi loading
    setState(() {
      // contoh user dummy sementara
      _isLoggedIn = true;
      _currentUser = UserModel(
        id: '001',
        name: 'Kenaz',
        email: 'kenaz@example.com',
        phone: '08123456789',
        position: 'Software Engineer',
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Attendance App',
      theme: ThemeData(primaryColor: AppColors.primary),
      home: _isLoggedIn && _currentUser != null
          ? MainWrapper(user: _currentUser!)
          : const LoginScreen(),
    );
  }
}
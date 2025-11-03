import 'package:antendance_app/models/user_model.dart';
import 'package:antendance_app/utils/colors.dart';
import 'package:flutter/material.dart';
import '/screens/home/home_screen.dart';
import '/screens/profile/profile_screen.dart';
import '/screens/home/attendance_screen.dart';

class MainWrapper extends StatefulWidget {
  final UserModel user; // ✅ tambahkan ini

 const MainWrapper({Key? key, required this.user}) : super(key: key); // ✅ tambahkan parameternya

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int _selectedIndex = 0;
  late List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      const HomeScreen(),
      const AttendanceScreen(),
      ProfileScreen(
        user: widget.user, // ✅ kirim data user ke halaman profil
        onLogout: _handleLogout,
      ),
    ];
  }

  void _handleLogout() {
    setState(() {
      // logic logout kalau mau reset user atau balik ke login
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: AppColors.primary,
        onTap: (index) {
          setState(() => _selectedIndex = index);
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt),
            label: 'Attendance',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
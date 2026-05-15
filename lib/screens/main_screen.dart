import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../widgets/islamic_background.dart';
import 'home_screen.dart';
import 'seerah_screen.dart';
import 'zikr_screen.dart';
import 'ahlebayt_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    SeerahScreen(),
    ZikrScreen(),
    AhleBaytScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],  // ✅ Removed IslamicBackground (purple gradient)
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: Colors.white,  // ✅ Changed to white
        unselectedItemColor: Colors.white54,  // ✅ Changed to light white
        backgroundColor: Colors.transparent,  // ✅ Transparent background
        elevation: 0,  // ✅ No shadow
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.history_edu_outlined), label: 'Seerah'),
          BottomNavigationBarItem(icon: Icon(Icons.mosque_outlined), label: 'Zikr'),
          BottomNavigationBarItem(icon: Icon(Icons.people_outline), label: 'Ahle-Bayt'),
        ],
      ),
    );
  }
}
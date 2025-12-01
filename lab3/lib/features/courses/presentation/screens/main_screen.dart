import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'home_screen.dart';

/// Ecranul principal care conține bottom navigation bar
/// și gestionează navigarea între diferite secțiuni
class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0; // Index-ul tab-ului curent

  // Lista de ecrane pentru fiecare tab
  final List<Widget> _screens = [
    HomeScreen(), // Ecranul Home
    Container(child: Center(child: Text("Courses Screen"))), // Placeholder
    Container(child: Center(child: Text("Saved Screen"))), // Placeholder
    Container(child: Center(child: Text("Profile Screen"))), // Placeholder
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex], // Afișează ecranul curent
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  /// Construiește bara de navigare de jos
  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: (index) {
        setState(() {
          _currentIndex = index;
        });
      },
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: Colors.teal,
      unselectedItemColor: Colors.grey,
      selectedFontSize: 12,
      unselectedFontSize: 12,
      items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.school),
          label: 'Courses',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.bookmark),
          label: 'Saved',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }
}
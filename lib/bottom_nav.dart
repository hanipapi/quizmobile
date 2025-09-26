import 'package:flutter/material.dart';
import 'profile/profile_page.dart'; // Mengimport Halaman Profile
import 'task/task_screens.dart'; // Mengimport HomePage (Menu Tugas)

// Bottom Navigation Page
class BottomNavPage extends StatefulWidget {
  const BottomNavPage({super.key});

  @override
  _BottomNavPageState createState() => _BottomNavPageState();
}

class _BottomNavPageState extends State<BottomNavPage> {
  int _currentIndex = 0;

  // Daftar halaman yang dimuat ke dalam Bottom Navigation
  final List<Widget> _pages = [
    const HomePage(), // Index 0: Home (Menu Tugas)
    const ProfilePage(), // Index 1: Profile
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

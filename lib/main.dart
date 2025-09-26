import 'package:flutter/material.dart';
import 'bottom_nav.dart'; // Import widget BottomNavPage

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Bangun Datar',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      // Arahkan ke BottomNavPage sebagai halaman awal
      home: const BottomNavPage(),
    );
  }
}

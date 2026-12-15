import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const DzTripApp());
}

class DzTripApp extends StatelessWidget {
  const DzTripApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DzTrip',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF087F45),
        ),
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
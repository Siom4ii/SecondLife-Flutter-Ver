import 'package:flutter/material.dart';
import 'screens/welcome_screen.dart';

void main() {
  runApp(SecondLifeApp());
}

class SecondLifeApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SecondLife',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Color(0xFF9370DB),
        scaffoldBackgroundColor: Color(0xFFD9EDF4),
        fontFamily: 'Poppins',
      ),
      home: WelcomeScreen(),
    );
  }
}

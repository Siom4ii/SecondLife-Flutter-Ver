import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'register_screen.dart';

class WelcomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFD9EDF4),
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/secondlifeicon.png',
                height: 200,
              ),
              SizedBox(height: 20),
              Text(
                'Welcome to SecondLife',
                style: TextStyle(
                  fontSize: 24,
                  fontFamily: 'SecondLife',
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF3C5C78),
                ),
              ),
              SizedBox(height: 12),
              Text(
                'Turn your old stuff into new opportunities.\nDonate, trade, or sell easily and join a caring community.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, color: Colors.black, fontFamily: 'Altone'),

              ),
              SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3A5C77),
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => RegisterScreen()));
                },
                child: Text(
                  'SIGN UP',
                  style: TextStyle(color: Colors.white, fontFamily: 'Altone'),
                ),
              ),
              SizedBox(height: 15),
              GestureDetector(
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => LoginScreen()));
                },
                child: Text(
                  'Already have an Account? Login Now',
                  style: TextStyle(color: Colors.black87, fontFamily: 'Altone'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

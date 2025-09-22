import 'package:flutter/material.dart';
import 'login_screen_bu.dart'; // make sure this file exists

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFECDDD5),
      body: Stack(
        children: [
          // Center content (logo + text)
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/splash_logo.png',
                  width: 292,
                  height: 245,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 20),
                const Text(
                  'ThyroCare',
                  style: TextStyle(
                    fontSize: 55,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF7F163D),
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),

          // Floating button at bottom center
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Center(
              child: FloatingActionButton.extended(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginScreen()),
                  );
                },
                icon: const Icon(Icons.arrow_forward),
                label: const Text('Get Started'),
                backgroundColor: const Color(0xFF7F163D),
                foregroundColor: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

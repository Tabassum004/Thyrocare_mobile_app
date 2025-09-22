import 'package:flutter/material.dart';
import 'thyro_test_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFECDDD5),
      body: SingleChildScrollView(
        // padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 04),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              decoration: const BoxDecoration(
                color: Color(0xFFD1A7B0),
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(30),
                  bottomLeft: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  // User avatar + App logo
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundImage: AssetImage('assets/images/profile.png'),
                      ),
                      const Spacer(),
                      Image.asset(
                        'assets/images/splash_logo.png', // Change as needed
                        height: 40,
                      ),
                    ],
                  ),
                  
                 const SizedBox(height: 16),

                  // Welcome text
                  const Text(
                    'Welcome',
                    style: TextStyle(fontSize: 16, color: Colors.black54),
                  ),
                  const Text(
                    'Tabassum',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF7F163D),
                    ),
                        
                  ),

                  // const Spacer(),

                  
                  
                ],
              ),
            ),

            const SizedBox(height: 32),
Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16),
  child: Column(
    children: [
      _buildMenuCard(
        iconPath: 'assets/images/stethoscope.png',
        label: 'Thyro Test',
        context: context,
        onTap: () {
          Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (context) => const ThyroTestScreen()),);
        },
      ),
      const SizedBox(height: 16),
      _buildMenuCard(
        iconPath: 'assets/images/food.png',
        label: 'Food Habit',
        context: context,
        onTap: () {},
      ),
      const SizedBox(height: 16),
      _buildMenuCard(
        iconPath: 'assets/images/doctor.png',
        label: 'Doctor Appointment',
        context: context,
        onTap: () {},
      ),
    ],
  ),
)

            // Menu cards

          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard({
    required String iconPath,
    required String label,
    required BuildContext context,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFC57355),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Color(0xFF7F163D), width: 2),
        ),
        child: Row(
          children: [
            // Icon circle
            Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Image.asset(
                iconPath,
                height: 40,
                width: 40,
              ),
            ),
            const SizedBox(width: 24),

            // Label
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

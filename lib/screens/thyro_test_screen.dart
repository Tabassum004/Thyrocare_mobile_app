import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'package:thyrocare/services/mlapi_service.dart';

class ThyroTestScreen extends StatefulWidget {
  const ThyroTestScreen({super.key});

  @override
  State<ThyroTestScreen> createState() => _ThyroTestScreenState();
}

class _ThyroTestScreenState extends State<ThyroTestScreen> {
  final TextEditingController tshController = TextEditingController();
  final TextEditingController t3Controller = TextEditingController();
  final TextEditingController tt4Controller = TextEditingController();

  @override
  void dispose() {
    tshController.dispose();
    t3Controller.dispose();
    tt4Controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFECDDD5),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Color(0xFFD1A7B0),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 26),
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 30,
                        backgroundImage: AssetImage('assets/images/profile.png'),
                      ),
                      const Spacer(),
                      Image.asset(
                        'assets/images/splash_logo.png',
                        height: 40,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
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
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Section title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  Image.asset('assets/images/stethoscope.png', height: 24),
                  const SizedBox(width: 8),
                  const Text(
                    'Thyro Test',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic,
                      color: Color(0xFF7F163D),
                    ),
                  ),
                ],
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Divider(
                color: Color(0xFF7F163D),
                thickness: 2,
                endIndent: 150,
              ),
            ),

            // Form with background image
            Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      _buildInputField(label: 'TSH report', controller: tshController),
                      const SizedBox(height: 20),
                      _buildInputField(label: 'T3 report', controller: t3Controller),
                      const SizedBox(height: 20),
                      _buildInputField(label: 'TT4 report', controller: tt4Controller),
                      const SizedBox(height: 40),
                      ElevatedButton(
                        onPressed: () async {
                          // print("TSH: ${tshController.text}");
                          // print("T3: ${t3Controller.text}");
                          // print("TT4: ${tt4Controller.text}");

                          if(tshController.text.isEmpty || t3Controller.text.isEmpty || tt4Controller.text.isEmpty){
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Please enter all values")),
                            );
                            return;
                          }
                          final result = await ApiService.submitThyroTest(
                            tsh: tshController.text,
                            t3: t3Controller.text,
                            tt4: tt4Controller.text,
                          );
                          if (result != null){
                            final prediction = result['prediction'];
                            final confidence = result['confidence'];

                            showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: Text('Result'),
                                  content: Text('$confidence ($prediction)'),
                                  actions: [
                                    TextButton(onPressed: () => Navigator.pop(context), child: Text('Dismiss')),
                                  ],
                                ),
                            );
                          } else {
                            //Show error message
                          }

                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF7F163D),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                        ),
                        child: const Text(
                          'Submit',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => const HomeScreen()),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF7F163D),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                        ),
                        child: const Text(
                          'Back',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned.fill(
                  child: IgnorePointer(
                    child: Opacity(
                      opacity: 0.15,
                      child: Image.asset(
                        'assets/images/splash_logo.png',
                        fit: BoxFit.contain,
                        alignment: Alignment.center,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField({required String label, required TextEditingController controller}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: const BorderSide(color: Color(0xFF7F163D), width: 2),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: const BorderSide(color: Color(0xFF7F163D), width: 2),
            ),
          ),
        ),
      ],
    );
  }
}

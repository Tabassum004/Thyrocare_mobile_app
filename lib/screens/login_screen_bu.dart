import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>{
  final TextEditingController _userIdController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool isLoading = false;
  
  Future<void> _login() async{
    final userId = _userIdController.text.trim();
    final password = _passwordController.text.trim();
    
    if (userId.isEmpty || password.isEmpty){
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter user id and password"))
      );
      return;
    }
    setState(() {
      isLoading = true;
    });
    try {
      final url = Uri.parse('https://tabassum.pythonanywhere.com/api/login/');
      final response = await http.post(
        url,
        headers: {'Content-Type':'application/json'},
          body: jsonEncode({'user_id': userId, 'password':password})
      );
      final data = jsonDecode(response.body);
      if (response.statusCode == 200){
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const HomeScreen()),
        );
      } else{
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Information Invalid")),
        );
      }
    } catch (e){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
}

@override
void dispose(){
    _userIdController.dispose();
    _passwordController.dispose();
    super.dispose();
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD1A7B0), // Outer background
      appBar: AppBar(
        backgroundColor: const Color(0xFFD1A7B0),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Align(
        alignment: const Alignment(0, -0.6),
        child: Container(
          padding: const EdgeInsets.all(24),
          margin: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFECDDD5),
            borderRadius: BorderRadius.circular(30),
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const Text(
                  'ThyroCare',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                    color: Color(0xFF7F163D),
                  ),
                ),
                const SizedBox(height: 12),
                Image.asset(
                  'assets/images/splash_logo.png', // Replace with your actual image path
                  width: 120,
                  height: 120,
                ),
                const SizedBox(height: 12),
                const Text(
                  'Login',
                  style: TextStyle(
                    fontSize: 24,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepOrange,
                  ),
                ),
                const SizedBox(height: 24),

                // Email field
                TextField(
                  controller: _userIdController, // controller added
                  decoration: InputDecoration(
                    hintText: 'User Id',
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: const BorderSide(color: Color(0xFF7F163D)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: const BorderSide(color: Color(0xFF7F163D), width: 2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Password field
                TextField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: 'Password',
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: const BorderSide(color: Color(0xFF7F163D)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: const BorderSide(color: Color(0xFF7F163D), width: 2),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                // Remember me
                Row(
                  children: [
                    Checkbox(
                      value: false,
                      onChanged: (_) {},
                      activeColor: const Color(0xFF7F163D),
                    ),
                    const Text('Remember me'),
                  ],
                ),

                const SizedBox(height: 10),

                // Login Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: isLoading ? null : _login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF7F163D),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    // onPressed: () {
                    //   Navigator.pushReplacement(
                    //     context,
                    //   MaterialPageRoute(builder: (context) => const HomeScreen()),);
                    // },
                    child: const Text(
                      'Login',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Color(0xFFFFFFFF)
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                const Text("or login with"),

                const SizedBox(height: 12),

                // Google login button
                OutlinedButton.icon(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFF7F163D)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                  icon: Image.asset(
                    'assets/images/google.png', // Your Google logo image
                    height: 20,
                  ),
                  label: const Text(
                    '',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

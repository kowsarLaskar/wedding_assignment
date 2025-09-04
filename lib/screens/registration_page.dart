import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'login_page.dart';
import 'package:assignment_wedding_venue/services/auth_service.dart';
import 'package:assignment_wedding_venue/utils/validators.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  String? errorMessage;

  void register() async {
    final emailError = Validators.validateEmail(emailController.text);
    final phoneError = Validators.validatePhone(phoneController.text);
    final passError = Validators.validatePassword(passwordController.text);

    if (emailError != null ||
        phoneError != null ||
        passError != null ||
        passwordController.text != confirmPasswordController.text) {
      setState(() => errorMessage =
          emailError ?? phoneError ?? passError ?? "Passwords do not match");
      return;
    }

    String? error = await AuthService.registerUser(
      nameController.text,
      emailController.text,
      phoneController.text,
      passwordController.text,
    );

    if (error != null) {
      setState(() => errorMessage = error);
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset("assets/images/bride-and-groom.jpg", fit: BoxFit.cover),
          Container(color: Colors.black.withOpacity(0.25)),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Column(
                children: [
                  Text("Create Account",
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFFFFD700),
                      )),
                  const SizedBox(height: 30),
                  TextField(
                      controller: nameController,
                      decoration: _inputDecoration("Full Name", Icons.person)),
                  const SizedBox(height: 18),
                  TextField(
                      controller: emailController,
                      decoration: _inputDecoration("Email", Icons.email)),
                  const SizedBox(height: 18),
                  TextField(
                      controller: phoneController,
                      decoration: _inputDecoration("Phone", Icons.phone)),
                  const SizedBox(height: 18),
                  TextField(
                      controller: passwordController,
                      obscureText: true,
                      decoration: _inputDecoration("Password", Icons.lock)),
                  const SizedBox(height: 18),
                  TextField(
                      controller: confirmPasswordController,
                      obscureText: true,
                      decoration:
                          _inputDecoration("Confirm Password", Icons.lock)),
                  if (errorMessage != null) ...[
                    const SizedBox(height: 10),
                    Text(
                      errorMessage!,
                      style: const TextStyle(
                        color: Color(0xFFFFD700), // gold color
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                  const SizedBox(height: 28),
                  ElevatedButton(
                      onPressed: register, child: const Text("Register")),
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const LoginScreen()),
                      );
                    },
                    child: Text("Already have an account? Login",
                        style: GoogleFonts.poppins(
                          color: const Color(0xFFFFD700),
                          fontWeight: FontWeight.bold,
                        )),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  InputDecoration _inputDecoration(String hint, IconData icon) {
    return InputDecoration(
      filled: true,
      fillColor: Colors.white.withOpacity(0.75),
      hintText: hint,
      prefixIcon: Icon(icon, color: Colors.pink),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
    );
  }
}

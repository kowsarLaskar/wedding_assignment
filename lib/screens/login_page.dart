import 'package:assignment_wedding_venue/utils/app_theme.dart';
import 'home_page.dart';
import 'registration_page.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  String? errorMessage;

  Future<void> login() async {
    // --- This is a mock login. Replace with your actual auth service call ---
    // String? error = await AuthService.loginUser(emailController.text, passwordController.text);

    // For demonstration, we'll simulate a successful login if fields are not empty
    String? error;
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      error = "Please fill in all fields.";
    }
    // --- End of mock logic ---

    if (error != null) {
      setState(() => errorMessage = error);
    } else {
      // ** SAVE LOGIN STATE **
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', true);

      // Navigate to home page
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background Image
          Image.asset(
            "assets/images/bride-and-groom.jpg", // Make sure you have this image
            fit: BoxFit.cover,
            color: Colors.black.withOpacity(0.4), // Apply a dark tint
            colorBlendMode: BlendMode.darken,
          ),
          // Gradient Overlay for style
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.accent.withOpacity(0.3), Colors.transparent],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Wedding Planner",
                      style: AppTheme.textTheme.displayLarge?.copyWith(
                        color: AppTheme.white,
                        fontSize: 36,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Sign in to continue",
                      style: AppTheme.textTheme.bodyMedium
                          ?.copyWith(color: AppTheme.white.withOpacity(0.8)),
                    ),
                    const SizedBox(height: 40),
                    TextField(
                      controller: emailController,
                      decoration:
                          _inputDecoration("Email", Icons.email_rounded),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 18),
                    TextField(
                      controller: passwordController,
                      obscureText: true,
                      decoration:
                          _inputDecoration("Password", Icons.lock_rounded),
                    ),
                    if (errorMessage != null) ...[
                      const SizedBox(height: 12),
                      Text(
                        errorMessage!,
                        style: AppTheme.textTheme.bodyMedium
                            ?.copyWith(color: Colors.amber.shade300),
                      ),
                    ],
                    const SizedBox(height: 28),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: login,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          backgroundColor: AppTheme.accent,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text("Login"),
                      ),
                    ),
                    const SizedBox(height: 24),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const RegisterScreen()),
                        );
                      },
                      child: Text(
                        "Don’t have an account? Register",
                        style: AppTheme.textTheme.bodyLarge?.copyWith(
                          color: AppTheme.white,
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.underline,
                          decorationColor: AppTheme.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration(String hint, IconData icon) {
    return InputDecoration(
      filled: true,
      fillColor: AppTheme.white.withOpacity(0.15),
      hintText: hint,
      hintStyle: AppTheme.textTheme.bodyMedium
          ?.copyWith(color: AppTheme.white.withOpacity(0.7)),
      prefixIcon: Icon(icon, color: AppTheme.white.withOpacity(0.8)),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: AppTheme.white.withOpacity(0.3)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppTheme.white, width: 2),
      ),
    );
  }
}

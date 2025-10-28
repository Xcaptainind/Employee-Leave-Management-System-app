import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_leave_app/main.dart';
import 'package:flutter_leave_app/utils/theme.dart';
import 'package:provider/provider.dart'; // <-- CORRECTED IMPORT

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void _onLogin() {
    // Mock login logic
    final authService = Provider.of<MockAuthService>(context, listen: false);
    authService.login();
    Navigator.of(context).pushReplacementNamed('/dashboard');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 60),
                // Animated Header
                const Text(
                  "Welcome Back,",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ).animate().fadeIn(delay: 300.ms).slideX(begin: -0.5),
                const SizedBox(height: 8),
                const Text(
                  "Sign in to continue!",
                  style: TextStyle(
                    fontSize: 18,
                    color: AppColors.textLight,
                  ),
                ).animate().fadeIn(delay: 500.ms).slideX(begin: -0.5),

                const SizedBox(height: 60),

                // Animated Form Fields
                _buildTextField(_emailController, "Email Address", Icons.email),
                const SizedBox(height: 20),
                _buildTextField(_passwordController, "Password", Icons.lock,
                    isPassword: true),

                const SizedBox(height: 40),

                // Animated Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _onLogin,
                    child: const Text("Login"),
                  ),
                ).animate().fadeIn(delay: 1100.ms).slideY(begin: 0.5),

                const SizedBox(height: 30),

                // Animated Footer
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Don't have an account?",
                      style: TextStyle(color: AppColors.textLight),
                    ),
                    TextButton(
                      onPressed: () {
                        // TODO: Navigate to Signup Screen
                      },
                      child: const Text(
                        "Sign Up",
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ).animate().fadeIn(delay: 1300.ms),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Helper widget for text fields with animation
  Widget _buildTextField(
      TextEditingController controller, String label, IconData icon,
      {bool isPassword = false}) {
    // Each field gets its own animation delay
    final delay = (label == "Email Address" ? 700 : 900).ms;

    return TextField(
      controller: controller,
      obscureText: isPassword,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: AppColors.textLight),
      ),
    ).animate().fadeIn(delay: delay).slideY(begin: 0.5);
  }
}


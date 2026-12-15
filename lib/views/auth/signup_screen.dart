import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/app_colors.dart';
import '../../controllers/auth_controller.dart';
import 'login_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirmPassword = TextEditingController();
  
  bool _hidden1 = true;
  bool _hidden2 = true;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirmPassword.dispose();
    super.dispose();
  }

  void _signUp() {
    if (!_formKey.currentState!.validate()) return;
    AuthController.instance.register(
      _name.text.trim(),
      _email.text.trim(),
      _password.text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authController = AuthController.instance;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.dark),
          onPressed: () => Get.back(),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 10),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('ERP Registration', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800, color: AppColors.dark)),
                    const SizedBox(height: 8),
                    const Text('Create your account to manage your business.', style: TextStyle(fontSize: 14, color: AppColors.muted)),
                    const SizedBox(height: 34),
                    
                    // Full Name
                    const Text('Full Name', style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.dark)),
                    const SizedBox(height: 9),
                    TextFormField(
                      controller: _name,
                      keyboardType: TextInputType.name,
                      decoration: const InputDecoration(hintText: 'John Doe', prefixIcon: Icon(Icons.person_outline_rounded)),
                      validator: (value) => (value == null || value.trim().isEmpty) ? 'Please enter your full name' : null,
                    ),
                    const SizedBox(height: 22),

                    // Email
                    const Text('Work Email', style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.dark)),
                    const SizedBox(height: 9),
                    TextFormField(
                      controller: _email,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(hintText: 'you@company.com', prefixIcon: Icon(Icons.mail_outline_rounded)),
                      validator: (value) {
                        final email = (value ?? '').trim();
                        if (!RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(email)) return 'Enter a valid email';
                        return null;
                      },
                    ),
                    const SizedBox(height: 22),
                    
                    // Password
                    const Text('Password', style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.dark)),
                    const SizedBox(height: 9),
                    TextFormField(
                      controller: _password,
                      obscureText: _hidden1,
                      decoration: InputDecoration(
                        hintText: 'Enter your password',
                        prefixIcon: const Icon(Icons.lock_outline_rounded),
                        suffixIcon: IconButton(
                          onPressed: () => setState(() => _hidden1 = !_hidden1),
                          icon: Icon(_hidden1 ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                        ),
                      ),
                      validator: (value) => (value ?? '').length < 6 ? 'Password must be at least 6 characters' : null,
                    ),
                    const SizedBox(height: 22),

                    // Confirm Password
                    const Text('Confirm Password', style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.dark)),
                    const SizedBox(height: 9),
                    TextFormField(
                      controller: _confirmPassword,
                      obscureText: _hidden2,
                      decoration: InputDecoration(
                        hintText: 'Confirm your password',
                        prefixIcon: const Icon(Icons.lock_outline_rounded),
                        suffixIcon: IconButton(
                          onPressed: () => setState(() => _hidden2 = !_hidden2),
                          icon: Icon(_hidden2 ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                        ),
                      ),
                      validator: (value) {
                        if ((value ?? '').isEmpty) return 'Please confirm your password';
                        if (value != _password.text) return 'Passwords do not match';
                        return null;
                      },
                    ),
                    const SizedBox(height: 35),
                    
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: Obx(() => FilledButton(
                        style: FilledButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                        onPressed: authController.isLoading.value ? null : _signUp,
                        child: authController.isLoading.value 
                            ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                            : const Text('Register Account', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                      )),
                    ),
                    const SizedBox(height: 20),
                    Center(
                      child: TextButton(
                        onPressed: () => Get.off(() => const LoginScreen()),
                        child: const Text('Already have an account? Sign in'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
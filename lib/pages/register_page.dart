import 'package:flutter/material.dart';
import 'package:fullstackapp/component/my_button.dart';
import 'package:fullstackapp/component/my_textfield.dart';
import 'package:fullstackapp/pages/login_page.dart';
import 'package:fullstackapp/services/auth_service.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final _auth = AuthService();
  bool _loading = false;

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _register() async {
    if (passwordController.text.trim() != confirmPasswordController.text.trim()) {
      _showError('Passwords do not match');
      return;
    }
    setState(() => _loading = true);
    try {
      final user = await _auth.registerWithEmail(emailController.text.trim(), passwordController.text.trim());
      if (user != null) {
        // registration successful, navigate to login
        if (!mounted) return;
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginPage()));
      }
    } on Exception catch (e) {
      if (mounted) _showError(e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(
            Icons.lock_open_outlined,
            size: 100,
            color: Theme.of(context).colorScheme.inversePrimary,
          ),

          const SizedBox(height: 25),

          Text(
            'Food Delivery App',
            style: TextStyle(fontSize: 16, color: Theme.of(context).colorScheme.inversePrimary),
          ),
          const SizedBox(height: 25),
          MyTextfield(controller: emailController, hintText: 'Email', obscureText: false),
          const SizedBox(height: 10),
          MyTextfield(controller: passwordController, hintText: 'Password', obscureText: true),
          const SizedBox(height: 10),
          MyTextfield(controller: confirmPasswordController, hintText: 'Confirm Password', obscureText: true),
          const SizedBox(height: 25),
          _loading ? const CircularProgressIndicator() : MyButton(onTap: _register, text: 'Register'),
          const SizedBox(height: 25),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text('Already have an account? ', style: TextStyle(color: Theme.of(context).colorScheme.inversePrimary)),
            const SizedBox(width: 5),
            GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => LoginPage()));
                },
                child: Text('Sign in ', style: TextStyle(color: Theme.of(context).colorScheme.inversePrimary, fontWeight: FontWeight.bold)))
          ])

        ]),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:fullstackapp/component/my_button.dart';
import 'package:fullstackapp/component/my_textfield.dart';
import 'package:fullstackapp/pages/home_page.dart';
import 'package:fullstackapp/pages/register_page.dart';
import 'package:fullstackapp/services/auth_service.dart';

// Converted to StatefulWidget to handle loading state

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final _auth = AuthService();
  bool _loading = false;

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _login() async {
    setState(() => _loading = true);
    try {
      final user = await _auth.signInWithEmail(emailController.text.trim(), passwordController.text.trim());
      if (user != null) {
        if (!mounted) return;
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomePage()));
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

          const SizedBox(height: 25),

          _loading
              ? const CircularProgressIndicator()
              : MyButton(onTap: _login, text: 'Login'),

          const SizedBox(height: 25),

          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text(
              'Not a member ? ',
              style: TextStyle(color: Theme.of(context).colorScheme.inversePrimary),
            ),
            const SizedBox(width: 5),
            GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => RegisterPage()));
                },
                child: Text('Register Now ', style: TextStyle(color: Theme.of(context).colorScheme.inversePrimary, fontWeight: FontWeight.bold)))

          ])
        ]),
      ),
    );
  }
}
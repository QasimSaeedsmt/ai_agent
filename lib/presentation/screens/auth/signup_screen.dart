// lib/presentation/screens/auth/signup_screen.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../services/auth_service.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _loading = false;
  String? _error;

  @override
  Widget build(BuildContext context) {
    final auth = AuthService();
    return Scaffold(
      appBar: AppBar(title: const Text('Sign Up')),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              TextFormField(
                  controller: _email, decoration: const InputDecoration(labelText: 'Email'), validator: (v) => v!.contains('@') ? null : 'Valid email required'),
              const SizedBox(height: 12),
              TextFormField(
                  controller: _password, decoration: const InputDecoration(labelText: 'Password'), obscureText: true, validator: (v) => v!.length >= 8 ? null : 'Min 8 chars'),
              const SizedBox(height: 12),
              TextFormField(
                  controller: _confirm, decoration: const InputDecoration(labelText: 'Confirm Password'), obscureText: true, validator: (v) => v == _password.text ? null : 'Passwords must match'),
              if (_error != null) ...[
                const SizedBox(height: 12),
                Text(_error!, style: const TextStyle(color: Colors.red)),
              ],
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _loading ? null : () async {
                  if (!_formKey.currentState!.validate()) return;
                  setState(() => _loading = true);
                  try {
                    await auth.signUpClient(email: _email.text.trim(), password: _password.text);
                    context.go('/login');
                  } catch (e) {
                    setState(() => _error = e.toString());
                  } finally {
                    setState(() => _loading = false);
                  }
                },
                child: _loading ? const CircularProgressIndicator() : const Text('Sign Up'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

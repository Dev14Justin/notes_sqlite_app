// lib/screens/login_screen.dart
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _loading = false;
  String? _error;

  void _tryLogin() async {
    setState(() {
      _error = null;
    });
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 500)); // simulate check

    final username = _usernameCtrl.text.trim();
    final password = _passwordCtrl.text;

    // Auth simple (modifier selon consignes)
    if (username == 'demo' && password == '1234') {
      // success -> navigate to notes
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, '/notes');
    } else {
      setState(() => _error = 'Nom d’utilisateur ou mot de passe incorrect.');
    }

    setState(() => _loading = false);
  }

  @override
  void dispose() {
    _usernameCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mes Notes')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Card(
              elevation: 6,
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Form(
                  key: _formKey,
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Image.asset('assets/images/note_banner.jpeg', height: 120, fit: BoxFit.cover),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _usernameCtrl,
                      decoration: const InputDecoration(labelText: 'Nom d’utilisateur'),
                      validator: (v) => v == null || v.isEmpty ? 'Entrez un nom d’utilisateur' : null,
                    ),
                    TextFormField(
                      controller: _passwordCtrl,
                      decoration: const InputDecoration(labelText: 'Mot de passe'),
                      obscureText: true,
                      validator: (v) => v == null || v.isEmpty ? 'Entrez un mot de passe' : null,
                    ),
                    if (_error != null) ...[
                      const SizedBox(height: 8),
                      Text(_error!, style: const TextStyle(color: Colors.red)),
                    ],
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: _loading ? null : _tryLogin,
                      child: _loading ? const CircularProgressIndicator() : const Text('Connexion'),
                    ),
                  ]),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

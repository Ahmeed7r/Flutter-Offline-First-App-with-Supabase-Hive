import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:offline_first/presentation/auth/authCubit.dart';
import 'package:offline_first/presentation/pages/NotesPage.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final email = TextEditingController();
    final pass = TextEditingController();

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: email, decoration: const InputDecoration(labelText: 'Email')),
            TextField(controller: pass, decoration: const InputDecoration(labelText: 'Password')),
            ElevatedButton(
              onPressed: () async {
                await context.read<AuthCubit>().login(email.text, pass.text);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const NotesPage()),
                );
              },
              child: const Text('Login'),
            )
          ],
        ),
      ),
    );
  }
}

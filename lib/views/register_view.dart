import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/auth_controller.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  bool isValidEmail(String email) {
    return RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email);
  }

  void showMessage(String msg, Color color) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.removeCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: color,
        duration: const Duration(milliseconds: 1200),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void register() {
    if (emailCtrl.text.isEmpty || passCtrl.text.isEmpty) {
      showMessage('Complete todos los campos', Colors.red);
      return;
    }

    if (!isValidEmail(emailCtrl.text)) {
      showMessage('Correo inválido', Colors.red);
      return;
    }

    if (passCtrl.text.length < 6) {
      showMessage('La contraseña debe tener mínimo 6 caracteres', Colors.red);
      return;
    }

    Provider.of<AuthController>(context, listen: false)
        .register(emailCtrl.text, passCtrl.text);

    showMessage('Usuario registrado correctamente', Colors.green);

    Future.delayed(const Duration(milliseconds: 300), () {
      Navigator.pop(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: emailCtrl,
              decoration: const InputDecoration(labelText: 'Correo'),
            ),
            TextField(
              controller: passCtrl,
              decoration: const InputDecoration(labelText: 'Contraseña'),
              obscureText: true,
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: register,
              child: const Text('Registrar'),
            ),
          ],
        ),
      ),
    );
  }
}

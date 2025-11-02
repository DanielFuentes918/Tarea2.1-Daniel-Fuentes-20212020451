import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:todo_app/src/source/auth.dart';
import 'package:todo_app/src/shared/utils.dart';
import 'package:todo_app/src/widgets/app_text_field.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  String? _required(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Campo obligatorio' : null;

  String? _emailValidator(String? v) {
    if (_required(v) != null) return 'Campo obligatorio';
    final ok = RegExp(r'^[\w\.\-]+@unah\.hn$').hasMatch(v!.trim());
    if (!ok) return 'Debe ser correo @unah.hn';
    return null;
  }

  String? _passwordValidator(String? v) {
    if (_required(v) != null) return 'Campo obligatorio';
    final hasLen = v!.length >= 6;
    final hasSpecial = RegExp(r'[^A-Za-z0-9]').hasMatch(v);
    if (!hasLen || !hasSpecial) {
      return 'Mínimo 6 caracteres y 1 caracter especial';
    }
    return null;
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      Utils.showSnackBar(
        context: context,
        title: 'Revisa los campos',
        color: Colors.red[300],
      );
      return;
    }
    Auth.register(
      name: _nameCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
      password: _passCtrl.text,
    );
    Utils.showSnackBar(context: context, title: 'Registro exitoso');
    // Con GoRouter: vuelve al Login reemplazando la ruta
    context.go('/');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              AppTextField(
                label: 'Nombre',
                controller: _nameCtrl,
                validator: _required,
              ),
              const SizedBox(height: 12),
              AppTextField(
                label: 'Correo',
                controller: _emailCtrl,
                validator: _emailValidator,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 12),
              AppTextField(
                label: 'Teléfono',
                controller: _phoneCtrl,
                validator: _required,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 12),
              AppTextField(
                label: 'Contraseña',
                controller: _passCtrl,
                validator: _passwordValidator,
                isPassword: true,
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _submit,
                  icon: const Icon(Icons.app_registration),
                  label: const Text('Crear cuenta'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

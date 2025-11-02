import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:todo_app/src/source/auth.dart';
import 'package:todo_app/src/shared/utils.dart';
import 'package:todo_app/src/widgets/app_text_field.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final formKey = GlobalKey<FormState>();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  bool rememberMe = false;

  @override
  void dispose() {
    emailCtrl.dispose();
    passCtrl.dispose();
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

  String? _passValidator(String? v) {
    if (_required(v) != null) return 'Campo obligatorio';
    final digits = RegExp(r'^\d{6,}$').hasMatch(v!);
    if (!digits) return 'Tu número de cuenta (mín. 6 dígitos)';
    return null;
  }

  void _submit() {
    if (!formKey.currentState!.validate()) {
      Utils.showSnackBar(
        context: context,
        title: 'Revisa los campos',
        color: Colors.red[300],
      );
      return;
    }

    final ok = Auth.login(
      email: emailCtrl.text.trim(),
      password: passCtrl.text.trim(),
    );

    if (!ok) {
      Utils.showSnackBar(
        context: context,
        title: 'Credenciales inválidas',
        color: Colors.red[300],
      );
      return;
    }

    // Aquí podrías persistir "rememberMe" en shared_preferences más adelante (opcional).
    context.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFFF5F6FA); // fondo claro suave
    final scheme = Theme.of(context).colorScheme;
    final accent = scheme.primary;

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Semantics(
                label: 'Pantalla de inicio de sesión',
                child: Card(
                  elevation: 3,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 24,
                    ),
                    child: Form(
                      key: formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Identidad visual / logo
                          Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: Column(
                              children: [
                                Container(
                                  width: 72,
                                  height: 72,
                                  decoration: BoxDecoration(
                                    color: accent.withOpacity(.1),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Icon(
                                    Icons.checklist_outlined,
                                    size: 42,
                                    color: accent,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  'Bienvenido a TODO',
                                  style: Theme.of(context).textTheme.titleLarge
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Organiza tu día sin distracciones',
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(color: Colors.black54),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 12),

                          // Campos
                          AppTextField(
                            label: 'Correo institucional',
                            controller: emailCtrl,
                            validator: _emailValidator,
                            keyboardType: TextInputType.emailAddress,
                          ),
                          const SizedBox(height: 12),
                          AppTextField(
                            label: 'Contraseña (número de cuenta)',
                            controller: passCtrl,
                            validator: _passValidator,
                            isPassword: true,
                            textInputAction: TextInputAction.done,
                          ),

                          const SizedBox(height: 8),

                          // Acciones auxiliares
                          Row(
                            children: [
                              Checkbox(
                                value: rememberMe,
                                onChanged: (v) =>
                                    setState(() => rememberMe = v ?? false),
                              ),
                              const Text('Recordarme'),
                              const Spacer(),
                              TextButton(
                                onPressed: () {
                                  Utils.showSnackBar(
                                    context: context,
                                    title: 'Función no implementada (demo)',
                                  );
                                },
                                child: const Text('¿Olvidaste tu contraseña?'),
                              ),
                            ],
                          ),

                          const SizedBox(height: 8),

                          // Botón de login
                          SizedBox(
                            width: double.infinity,
                            height: 52,
                            child: ElevatedButton(
                              onPressed: _submit,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: accent,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                textStyle: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              child: const Text('Iniciar sesión'),
                            ),
                          ),

                          const SizedBox(height: 14),

                          // Social (opcional)
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: () => Utils.showSnackBar(
                                    context: context,
                                    title: 'Google (demo)',
                                  ),
                                  icon: const Icon(Icons.g_mobiledata),
                                  label: const Text('Google'),
                                  style: OutlinedButton.styleFrom(
                                    minimumSize: const Size.fromHeight(48),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: () => Utils.showSnackBar(
                                    context: context,
                                    title: 'Apple (demo)',
                                  ),
                                  icon: const Icon(Icons.apple),
                                  label: const Text('Apple'),
                                  style: OutlinedButton.styleFrom(
                                    minimumSize: const Size.fromHeight(48),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          // Crear cuenta
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text('¿No tienes cuenta?'),
                              TextButton(
                                onPressed: () => context.push('/register'),
                                child: const Text('Crear cuenta'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

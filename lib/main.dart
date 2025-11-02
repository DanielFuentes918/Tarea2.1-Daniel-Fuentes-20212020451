import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:todo_app/src/views/login_page.dart';
import 'package:todo_app/src/views/register_page.dart';
import 'package:todo_app/src/views/home_page.dart';
import 'package:todo_app/src/views/admin_todo_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          name: 'login',
          builder: (context, state) => const LoginPage(),
        ),
        GoRoute(
          path: '/register',
          name: 'register',
          builder: (context, state) => const RegisterPage(),
        ),
        GoRoute(
          path: '/home',
          name: 'home',
          builder: (context, state) => HomePage(),
          routes: [
            // Si usas edición con id
            GoRoute(
              path: 'admin/:id',
              name: 'edit-todo',
              builder: (context, state) =>
                  AdminTodoPage(todo: state.extra as Map<String, dynamic>?),
            ),
            // Crear
            GoRoute(
              path: 'admin',
              name: 'new-todo',
              builder: (context, state) => const AdminTodoPage(),
            ),
          ],
        ),
      ],
    );

    return MaterialApp.router(
      routerConfig: router,
      debugShowCheckedModeBanner: false,
      title: 'Todo - App',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
        snackBarTheme: const SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
        ),
      ),
    );
  }
}

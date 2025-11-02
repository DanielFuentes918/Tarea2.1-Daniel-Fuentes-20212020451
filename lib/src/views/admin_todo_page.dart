import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:todo_app/api/todos.dart';
import 'package:todo_app/src/shared/utils.dart';
import 'package:todo_app/src/widgets/app_text_field.dart';

class AdminTodoPage extends StatefulWidget {
  const AdminTodoPage({super.key, this.todo});
  final Map<String, dynamic>? todo;

  @override
  State<AdminTodoPage> createState() => _AdminTodoPageState();
}

class _AdminTodoPageState extends State<AdminTodoPage> {
  final _formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final FocusNode titleFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    if (widget.todo != null) {
      titleController.text = widget.todo!['title'] ?? '';
      descriptionController.text = widget.todo!['description'] ?? '';
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    titleFocus.dispose();
    super.dispose();
  }

  void _save(BuildContext context) {
    if (!_formKey.currentState!.validate()) {
      Utils.showSnackBar(
        context: context,
        title: "Revisa los campos",
        color: Colors.red[300],
      );
      return;
    }

    final todoId = GoRouterState.of(context).pathParameters['id'];

    int id;
    if (todoId == null) {
      final nextId =
          (todoList.isNotEmpty
              ? todoList
                    .map((e) => (e['id'] as int?) ?? 0)
                    .reduce((a, b) => a > b ? a : b)
              : 0) +
          1;
      id = nextId;
    } else {
      id = int.tryParse(todoId) ?? (widget.todo?['id'] ?? 0);
      if (id == 0) {
        id =
            (todoList.isNotEmpty
                ? todoList
                      .map((e) => (e['id'] as int?) ?? 0)
                      .reduce((a, b) => a > b ? a : b)
                : 0) +
            1;
      }
    }

    final Map<String, dynamic> newTodo = {
      'id': id,
      'title': titleController.text.trim(),
      'description': descriptionController.text.trim(),
      'completed': widget.todo?['completed'] ?? false,
    };

    if (todoId == null) {
      // crear
      todoList.add(newTodo);
      Utils.showSnackBar(context: context, title: "Tarea creada correctamente");
    } else {
      // editar
      final idx = todoList.indexWhere(
        (t) => (t['id']?.toString() ?? '') == id.toString(),
      );
      if (idx != -1) {
        todoList[idx] = newTodo;
        Utils.showSnackBar(context: context, title: "Tarea actualizada");
      } else {
        todoList.add(newTodo);
        Utils.showSnackBar(
          context: context,
          title: "Tarea creada (no se encontró la original)",
        );
      }
    }

    titleController.clear();
    descriptionController.clear();

    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final todoId = GoRouterState.of(context).pathParameters['id'];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.todo == null
              ? 'Creación de una nueva tarea'
              : 'Editando la tarea # $todoId',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              AppTextField(
                label: 'Título',
                controller: titleController,
                keyboardType: TextInputType.text,
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'El título es obligatorio'
                    : null,
              ),
              const SizedBox(height: 16),
              AppTextField(
                label: 'Descripción',
                controller: descriptionController,
                keyboardType: TextInputType.multiline,
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'La descripción es obligatoria'
                    : null,
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue[300],
        onPressed: () => _save(context),
        child: Icon(Icons.save, color: Colors.blue[50]),
      ),
    );
  }
}

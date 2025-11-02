import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:todo_app/api/todos.dart';
import 'package:todo_app/src/shared/utils.dart';
import 'package:todo_app/src/widgets/item_list.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Future<void> _goToCreate() async {
    await context.pushNamed('new-todo');
    setState(() {});
  }

  Future<void> _goToEdit(Map<String, dynamic> todo) async {
    final id = todo['id'].toString();
    await context.pushNamed(
      'edit-todo',
      pathParameters: {'id': id},
      extra: todo,
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.red[50],
                    radius: 40,
                    child: Text(
                      'JA',
                      style: TextStyle(fontSize: 42, color: Colors.red[400]),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text('Juan Alvarenga'),
                ],
              ),
            ),
            const ListTile(leading: Icon(Icons.home), title: Text('Inicio')),
            const ListTile(
              leading: Icon(Icons.important_devices),
              title: Text('Importantes'),
            ),
            const ListTile(
              leading: Icon(Icons.warning),
              title: Text('Críticas'),
            ),
            ListTile(
              leading: const Icon(Icons.calendar_month_rounded),
              title: const Text('Nueva tarea'),
              onTap: () async {
                Navigator.of(context).pop(); // cierra Drawer
                await _goToCreate();
              },
            ),
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text('Configuraciones'),
            ),
            const Divider(),
            const ListTile(
              leading: Icon(Icons.settings),
              title: Text('Preferencias'),
            ),
          ],
        ),
      ),
      appBar: AppBar(title: const Text('TODO-App')),
      body: ListView.builder(
        itemCount: todoList.length,
        itemBuilder: (BuildContext context, int index) {
          final todo = todoList[index];

          return Dismissible(
            key: Key(todo['id'].toString()),
            // 1) Aquí solo decidimos si se dismisea o no. NO removemos nada.
            confirmDismiss: (direction) async {
              if (direction == DismissDirection.endToStart) {
                // Derecha -> izquierda: editar (NO dismisea)
                await _goToEdit(todo);
                return false;
              }

              // Izquierda -> derecha: eliminar (preguntar)
              final ok = await Utils.showConfirm(
                context: context,
                confirmButton: () {
                  // Solo cerramos el diálogo indicando "true". NO remover aquí.
                  Navigator.of(context).pop(true);
                },
              );

              return ok == true;
            },
            // 2) Eliminar de verdad aquí, una sola vez.
            onDismissed: (direction) {
              // Llega aquí solo si confirmDismiss devolvió true (eliminar)
              setState(() {
                // OJO: index puede cambiar si hubo ediciones; por seguridad buscamos por id
                final idx = todoList.indexWhere((t) => t['id'] == todo['id']);
                if (idx != -1) {
                  todoList.removeAt(idx);
                }
              });
              Utils.showSnackBar(
                context: context,
                title: 'Tarea eliminada',
                color: Colors.red[300],
              );
            },

            // Fondo al arrastrar izquierda→derecha (eliminar)
            background: Container(
              padding: const EdgeInsets.only(left: 16),
              color: Colors.red,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Icon(
                  Icons.delete_outline_rounded,
                  color: Colors.red[50],
                  size: 30,
                ),
              ),
            ),

            // Fondo al arrastrar derecha→izquierda (editar)
            secondaryBackground: Container(
              padding: const EdgeInsets.only(right: 16),
              color: Colors.blue,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Text(
                    'Modificar',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 12),
                  Icon(Icons.edit_outlined, color: Colors.blue[50], size: 30),
                ],
              ),
            ),

            child: GestureDetector(
              onTap: () => _goToEdit(todo),
              child: ItemList(todo: todo),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue[300],
        onPressed: _goToCreate,
        child: Icon(Icons.add, color: Colors.blue[50]),
      ),
    );
  }
}

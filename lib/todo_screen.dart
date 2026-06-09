import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_management/add_todo_sceen.dart';
import 'package:state_management/todo_list_provider.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todo\'s')),
      body: Consumer<TodoListProvider>(
        builder: (context, todoListProvider, _) {
          return ListView.builder(
            itemCount: todoListProvider.todoList.length,
            itemBuilder: (context, index) {
              final todo = todoListProvider.todoList[index];
              return Padding(
                padding: const EdgeInsets.all(5.0),
                child: Card(
                  color: Colors.greenAccent,
                  child: ListTile(
                    title: Text(
                      todo.title,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text('Created At: ${todo.createdAt}'),
                    trailing: IconButton(
                      style: IconButton.styleFrom(
                        foregroundColor: Colors.redAccent,
                      ),
                      onPressed: () {
                        context.read<TodoListProvider>().deleteTodo(todo.id);
                      },
                      icon: const Icon(Icons.delete),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _onTapAddNewodo,
        child: const Icon(Icons.add),
      ),
    );
  }

  void _onTapAddNewodo() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddTodoSceen()),
    );
  }
}

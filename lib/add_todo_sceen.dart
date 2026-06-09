import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_management/todo.dart';
import 'package:state_management/todo_list_provider.dart';

class AddTodoSceen extends StatefulWidget {
  const AddTodoSceen({super.key});

  @override
  State<AddTodoSceen> createState() => _AddTodoSceenState();
}

class _AddTodoSceenState extends State<AddTodoSceen> {
  final TextEditingController _titleTEController = TextEditingController();

  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Todo')),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            TextFormField(
              controller: _titleTEController,
              decoration: const InputDecoration(hintText: 'Title'),
            ),
            SizedBox(height: 10),
            FilledButton(
              onPressed: _onTapAddTodo,
              child: const Text('Add Todo'),
            ),
          ],
        ),
      ),
    );
  }

  void _onTapAddTodo() {
    final title = _titleTEController.text.trim();
    Todo newTodo = Todo(
      id: DateTime.now().millisecondsSinceEpoch,
      title: title,
      status: 'Pending',
      createdAt: DateTime.now(),
    );
    context.read<TodoListProvider>().addTodo(newTodo);
    _titleTEController.clear();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Added New Todo')));
  }
}

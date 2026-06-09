import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_management/todo_list_provider.dart';
import 'package:state_management/todo_screen.dart';

void main() {
  runApp(const TodoApp());
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (ctx) => TodoListProvider())],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Todo App',

        home: const TodoScreen(),
      ),
    );
  }
}

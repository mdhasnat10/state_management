import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:state_management/todo.dart';

class TodoListProvider extends ChangeNotifier {
  final List<Todo> _todolist = [];

  List<Todo> get todoList => _todolist;

  void addTodo(Todo newTodo) {
    _todolist.add(newTodo);
    notifyListeners();
  }

  void deleteTodo(int todoId) {
    _todolist.removeWhere((todo) => todo.id == todoId);
    notifyListeners();
  }
}

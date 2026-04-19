 import 'package:flutter_todo_list/datebase/todo.dart';

class AppDatabase {
  List<Todo> todoList = [

  ];

  List<Todo> getList() {
    return todoList;
  }

  void addTodo(Todo todo) {
    todoList.add(todo);
  }
}
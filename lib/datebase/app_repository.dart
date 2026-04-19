import 'package:flutter_todo_list/datebase/app_database.dart';
import 'package:flutter_todo_list/datebase/todo.dart';

abstract class AppRepository {
  List<Todo> getList();
  void addTodo(Todo todo);
}

class AppRepositoryImplementation implements AppRepository {
  final AppDatabase db;

  AppRepositoryImplementation({required this.db});

  @override
  List<Todo> getList() => db.getList();

  @override
  void addTodo(Todo todo) {
    return db.addTodo(todo);
  }
}

import 'package:flutter_todo_list/datebase/todo.dart';

final class HomeState {}

final class HomeInitialState extends HomeState {}

final class LoadingState extends HomeState {}

final class ErrorState extends HomeState {
  ErrorState({required this.message});

  final String message;
}

final class LoadedTodoState extends HomeState {
  LoadedTodoState({required this.items});

  final List<Todo> items;
}

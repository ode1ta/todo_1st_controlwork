import 'package:flutter/material.dart';
import 'package:flutter_todo_list/datebase/app_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_todo_list/datebase/todo.dart';
import 'package:flutter_todo_list/home/home_state.dart';

class HomeViewModel extends Cubit<HomeState> {
  final AppRepository repo;

  HomeViewModel({required this.repo}) : super(HomeInitialState());

  Future<void> getList() async {
    emit(LoadingState());
    try {
      final items = repo.getList();
      emit(LoadedTodoState(items: items));
    } catch (e) {
      emit(ErrorState(message: e.toString()));
    }
  }

  void addTodo(Todo todo) async {
    print("=== addTodo called: ${todo.title}");
    try {
      repo.addTodo(todo);
      print("=== repo.addTodo done, calling getList");
      await getList();
      print("=== getList done");
    } catch (e) {
      print("=== error: $e");
      emit(ErrorState(message: e.toString()));
    }
  }
}

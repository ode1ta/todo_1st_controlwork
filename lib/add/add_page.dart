import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_todo_list/datebase/app_database.dart';
import 'package:flutter_todo_list/datebase/todo.dart';
import 'dart:async';
import 'package:flutter_todo_list/home/home_view_model.dart';

class AddPage extends StatefulWidget {
  final AppDatabase db;

  const AddPage({super.key, required this.db});

  @override
  State<StatefulWidget> createState() => _AddPage();
}

class _AddPage extends State<AddPage> {
  late Timer _timer;
  int id = 0;
  final TextEditingController _textEditingController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final date = DateTime.now();
      print("${date.minute}: ${date.second}");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Добавить задачу")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: _textEditingController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Введите название задачи',
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  id++;
                  print(widget.db.todoList);
                  setState(() {
                    _saveUpdatedTodoList(id: id);
                  });
                },
                child: const Text(
                  "Сохранить",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _saveUpdatedTodoList({required int id}) {
    context.read<HomeViewModel>().addTodo(
      Todo(
        id: id,
        title: _textEditingController.text,
        date: DateTime.now(),
        isDone: false,
      ),
    );

    Navigator.pop(context);
  }

  @override
  void dispose() {
    _timer.cancel();
    _textEditingController.dispose();
    super.dispose();
  }
}
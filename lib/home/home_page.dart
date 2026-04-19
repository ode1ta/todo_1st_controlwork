import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  final Function(bool) toggleTheme;
  final bool isDark;

  const MyHomePage({
    super.key,
    required this.toggleTheme,
    required this.isDark,
  });

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Color> colors = [];
  List<bool> opened = [];

  int? firstIndex;
  int errors = 0;
  bool isGameOver = false;
  String message = "";

  @override
  void initState() {
    super.initState();
    generateColors();
    opened = List.generate(colors.length, (_) => false);
  }

  void generateColors() {
    colors = [
      Colors.red,
      Colors.red,
      Colors.blue,
      Colors.blue,
    ];
    colors.shuffle();
  }

  void onTap(int index) {
    if (isGameOver) return;
    if (opened[index]) return;

    setState(() {
      opened[index] = true;

      if (firstIndex == null) {
        firstIndex = index;
      } else {
        if (colors[firstIndex!] == colors[index]) {
          message = "Успешно";
          firstIndex = null;
        } else {
          errors++;
          message = "Не совпадает";

          Future.delayed(const Duration(milliseconds: 500), () {
            setState(() {
              opened[firstIndex!] = false;
              opened[index] = false;

              if (errors > 1) {
                isGameOver = true;
                message = "Игра окончена";
              }

              firstIndex = null;
            });
          });
        }
      }
    });
  }

  Widget buildCard(int index) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: TextButton(
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
          ),
          onPressed: () => onTap(index),
          child: Container(
            height: 100,
            decoration: BoxDecoration(
              color: opened[index] ? colors[index] : Colors.grey,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      body: Center(
        child: Container(
          width: 350,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Найти пару",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text("Ошибки: $errors"),
              const SizedBox(height: 20),

              Row(
                children: [
                  buildCard(0),
                  buildCard(1),
                ],
              ),
              Row(
                children: [
                  buildCard(2),
                  buildCard(3),
                ],
              ),

              const SizedBox(height: 20),

              Text(
                message,
                style: TextStyle(
                  color: message == "Успешно"
                      ? Colors.green
                      : Colors.red,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class Todo {
  int id;
  final String title;
  final DateTime date;
  final bool isDone;

  Todo({
    this.id = 0,
    required this.title,
    required this.date,
    required this.isDone,
  });
}

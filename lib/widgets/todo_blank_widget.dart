import 'package:flutter/material.dart';

class TodoBlankWidget extends StatefulWidget {
  TodoBlankWidget({
    super.key,
    required this.title,
    required this.id,
    required this.isDone,
    required this.date,
  });

  final String title;
  final int id;
  bool isDone;
  final DateTime date;

  @override
  State<TodoBlankWidget> createState() => _TodoBlankWidgetState();
}

class _TodoBlankWidgetState extends State<TodoBlankWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 5, bottom: 5),
      child: Card(
        color: Colors.blue,
        child: Row(
          crossAxisAlignment: .center,
          children: [
            Checkbox(
              value: widget.isDone,
              fillColor: MaterialStateProperty.resolveWith(
                (states) => Colors.grey,
              ),
              onChanged: (value) {
                setState(() {
                  widget.isDone = value!;
                });
              },
            ),
            Text(
              widget.title,
              style: TextStyle(
                fontSize: 15,
                color: widget.isDone ? Colors.black : Colors.white,
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                "${widget.date.day}.${widget.date.month}.${widget.date.year}",
                style: TextStyle(fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
    // ListTile(
    //   leading: Checkbox(
    //     value: widget.isDone,
    //     onChanged: (value) {
    //       setState(() {
    //         widget.isDone = value!;
    //       });
    //     },
    //   ),
    //   title: Text(widget.title),
    //   trailing: Text(
    //     "${widget.date.day}.${widget.date.month}.${widget.date.year}",
    //   ),
    // );
  }
}

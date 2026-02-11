import 'package:flutter/material.dart';
import 'package:mobiux_todo_app/main.dart';
import 'package:mobiux_todo_app/todo/models/todo.dart';

class TodoListItemWidget extends StatelessWidget {
  const TodoListItemWidget({super.key, required this.todo});
  final Todo todo;

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    if (date.year == now.year &&
        date.month == now.month &&
        date.day == now.day) {
      return 'Today';
    }
    return '${date.day}/${date.month}/${date.year}';
  }

  String _formatTime(DateTime date) {
    return '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      tileColor: Colors.grey[100],
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconAndTextWidget(
                text: _formatDate(todo.dueDate),
                icon: Icons.calendar_month,
              ),
              SizedBox(width: 16),
              IconAndTextWidget(
                text: _formatTime(todo.dueDate),
                icon: Icons.access_time,
              ),
            ],
          ),
          Text(todo.title),
        ],
      ),
      leading: IconButton(
        onPressed: () {},
        icon: Icon(
          todo.completed ? Icons.check_circle : Icons.circle_outlined,
          color: Colors.blue,
        ),
      ),
      trailing: IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
    );
  }
}

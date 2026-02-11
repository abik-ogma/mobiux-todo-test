import 'package:flutter/material.dart';
import 'package:mobiux_todo_app/todo/models/todo.dart';

class TodoCard extends StatelessWidget {
  const TodoCard({
    super.key,
    required this.todo,
    required this.onToggleComplete,
    this.isUpdating = false,
  });

  final Todo todo;
  final VoidCallback onToggleComplete;
  final bool isUpdating;

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    final nextWeekEnd = today.add(const Duration(days: 7));
    final dateOnly = DateTime(date.year, date.month, date.day);

    if (dateOnly == today) return 'Today';
    if (dateOnly == tomorrow) return 'Tomorrow';
    if (dateOnly.isAfter(tomorrow) && dateOnly.isBefore(nextWeekEnd)) {
      return 'This Week';
    }
    if (dateOnly.isAfter(today) &&
        dateOnly.isBefore(today.add(const Duration(days: 14)))) {
      return 'Next Week';
    }
    return '${date.day}/${date.month}/${date.year}';
  }

  String _formatTime(DateTime date) {
    final hour = date.hour > 12 ? date.hour - 12 : date.hour;
    final period = date.hour >= 12 ? 'PM' : 'AM';
    return '${hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')} $period';
  }

  bool get _isOverdue =>
      !todo.completed && todo.dueDate.isBefore(DateTime.now());

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: isUpdating ? 0.5 : 1.0,
      child: Card(
        elevation: 0,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: Colors.grey[200]!),
        ),
        margin: const EdgeInsets.symmetric(vertical: 4),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 8,
            vertical: 8,
          ),
          leading: isUpdating
              ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : IconButton(
                  onPressed: onToggleComplete,
                  icon: Icon(
                    todo.completed ? Icons.check_circle : Icons.circle_outlined,
                    size: 28,
                    color: Colors.blue,
                  ),
                ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _MetadataChip(
                    icon: Icons.calendar_month_outlined,
                    label: _formatDate(todo.dueDate),
                    color: _isOverdue ? Colors.red : Colors.grey,
                  ),
                  const SizedBox(width: 12),
                  _MetadataChip(
                    icon: Icons.access_time,
                    label: _formatTime(todo.dueDate),
                    color: Colors.grey,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                todo.title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  decoration: todo.completed
                      ? TextDecoration.lineThrough
                      : null,
                  color: todo.completed ? Colors.grey : Colors.black87,
                ),
              ),
            ],
          ),
          trailing: IconButton(
            onPressed: onToggleComplete,
            icon: const Icon(Icons.more_vert, color: Colors.grey),
          ),
        ),
      ),
    );
  }
}

class _MetadataChip extends StatelessWidget {
  const _MetadataChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 4),
        Text(label, style: TextStyle(fontSize: 12, color: color)),
      ],
    );
  }
}

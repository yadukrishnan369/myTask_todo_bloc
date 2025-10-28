import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mytask/bloc/task_bloc.dart';
import 'package:mytask/bloc/task_event.dart';
import 'package:mytask/models/task_model.dart';
import 'package:mytask/screens/add_edit_task_screen.dart';

class TaskTile extends StatelessWidget {
  final Task task;

  const TaskTile({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    // colors based on task completion
    final cardColor =
        task.isCompleted ? Colors.green.shade200 : Colors.orange.shade200;
    final titleColor =
        task.isCompleted ? Colors.green.shade900 : Colors.orange.shade900;
    final subtitleColor =
        task.isCompleted ? Colors.green.shade700 : Colors.orange.shade700;

    return Card(
      color: cardColor,
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
      child: ListTile(
        leading: Checkbox(
          value: task.isCompleted,
          activeColor: Colors.deepPurple,
          onChanged: (value) {
            if (value != null) {
              context.read<TaskBloc>().add(ToggleTaskCompleted(task.id, value));
            }
          },
        ),
        title: Text(
          task.title,
          style: GoogleFonts.poppins(
            fontSize: 18,
            color: titleColor,
            fontWeight: FontWeight.bold,
            decoration: task.isCompleted ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle:
            task.description != null && task.description!.isNotEmpty
                ? Text(
                  task.description!,
                  style: TextStyle(
                    color: subtitleColor,
                    decoration:
                        task.isCompleted ? TextDecoration.lineThrough : null,
                  ),
                )
                : null,
        trailing: PopupMenuButton<String>(
          onSelected: (value) async {
            if (value == 'edit') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AddEditTaskScreen(existingTask: task),
                ),
              );
            } else if (value == 'delete') {
              final confirm = await showDialog(
                context: context,
                builder:
                    (_) => AlertDialog(
                      title: const Text(
                        'Are you sure you want to delete this task?',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context, false),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context, true),
                          child: const Text('Delete'),
                        ),
                      ],
                    ),
              );
              if (confirm == true) {
                context.read<TaskBloc>().add(DeleteTask(task.id));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Task deleted successfully!"),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            }
          },
          itemBuilder:
              (_) => const [
                PopupMenuItem(value: 'edit', child: Text('Edit')),
                PopupMenuItem(value: 'delete', child: Text('Delete')),
              ],
          icon: const Icon(Icons.more_vert),
        ),
      ),
    );
  }
}

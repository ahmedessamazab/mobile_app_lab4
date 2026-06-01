import 'package:flutter/material.dart';
import '../../models/task.dart';

class TaskDetailsScreen extends StatefulWidget {
  const TaskDetailsScreen({
    super.key,
    required this.task,
    required this.onSave,
  });

  final Task task;
  final Function(Task) onSave;

  @override
  State<TaskDetailsScreen> createState() =>
      _TaskDetailsScreenState();
}

class _TaskDetailsScreenState
    extends State<TaskDetailsScreen> {
  late TextEditingController _titleController;

  @override
  void initState() {
    super.initState();

    _titleController = TextEditingController(
      text: widget.task.title,
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  void _saveChanges() {
    String newTitle =
        _titleController.text.trim();

    if (newTitle.isNotEmpty) {
      widget.onSave(
        Task(
          title: newTitle,
          isCompleted:
              widget.task.isCompleted,
        ),
      );

      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'The title cant be empty',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task details'),
      ),
      body: Padding(
        padding:
            const EdgeInsets.all(16.0),
        child: TextField(
          controller: _titleController,
          decoration:
              const InputDecoration(
            labelText: 'Task title',
          ),
        ),
      ),
      floatingActionButton:
          FloatingActionButton(
        onPressed: _saveChanges,
        child: const Icon(Icons.save),
      ),
    );
  }
}
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/task.dart';

class LocalStorage {
  static const String _key = 'taskList';

  Future<void> saveTaskList(
    List<Task> tasks,
    BuildContext context,
  ) async {
    try {
      final prefs =
          await SharedPreferences.getInstance();

      List<String> taskList =
          tasks.map((task) {
        return jsonEncode({
          'title': task.title,
          'isCompleted': task.isCompleted,
        });
      }).toList();

      await prefs.setStringList(
        _key,
        taskList,
      );

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text('Save tasks'),
        ),
      );
    } catch (error) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content:
              Text('Error saving tasks: $error'),
        ),
      );
    }
  }

  Future<List<Task>> loadTaskList(
    BuildContext context,
  ) async {
    try {
      final prefs =
          await SharedPreferences.getInstance();

      final taskList =
          prefs.getStringList(_key);

      if (taskList != null) {
        return taskList.map((task) {
          final map =
              jsonDecode(task)
                  as Map<String, dynamic>;

          return Task(
            title: map['title'],
            isCompleted:
                map['isCompleted'],
          );
        }).toList();
      }

      return [];
    } catch (error) {
      return [];
    }
  }
}
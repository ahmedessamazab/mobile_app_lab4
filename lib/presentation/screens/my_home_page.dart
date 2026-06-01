import 'package:flutter/material.dart';

import '../../models/task.dart';
import '../../services/local_storage.dart';
import '../widgets/task_details_screen.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() =>
      _MyHomePageState();
}

class _MyHomePageState
    extends State<MyHomePage> {
  final LocalStorage localStorage =
      LocalStorage();

  List<Task> tasks = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    List<Task> loadedTasks =
        await localStorage
            .loadTaskList(context);

    setState(() {
      tasks = loadedTasks;
    });
  }

  Future<void> saveData() async {
    await localStorage.saveTaskList(
      tasks,
      context,
    );
  }

  Future<void> addTask(
      String title) async {
    setState(() {
      tasks.insert(
        0,
        Task(title: title),
      );
    });

    await saveData();
  }

  Future<void> removeTask(
      int index) async {
    setState(() {
      tasks.removeAt(index);
    });

    await saveData();
  }

  Future<void> updateTask(
    Task updatedTask,
    int index,
  ) async {
    setState(() {
      tasks[index] = updatedTask;
    });

    await saveData();
  }

  Future<void> changeStatus(
    int index,
    bool newValue,
  ) async {
    setState(() {
      tasks[index].isCompleted =
          newValue;
    });

    await saveData();
  }

  void goToAddTask() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            TaskDetailsScreen(
          task: Task(title: ''),
          onSave: (newTask) {
            setState(() {
              tasks.insert(0, newTask);
            });

            saveData();
          },
        ),
      ),
    );
  }

  void goToTaskDetails(Task task) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            TaskDetailsScreen(
          task: task,
          onSave: (updatedTask) {
            setState(() {
              int index =
                  tasks.indexOf(task);

              tasks[index] =
                  updatedTask;
            });

            saveData();
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            const Text('Task App'),
      ),

      body: ListView.builder(
        itemCount: tasks.length,

        itemBuilder:
            (context, index) {
          final task = tasks[index];

          return Card(
            child: ListTile(
              leading: Checkbox(
                value:
                    task.isCompleted,
                onChanged:
                    (bool? value) {
                  changeStatus(
                    index,
                    value!,
                  );
                },
              ),

              title: Text(
                task.title,
                style: TextStyle(
                  decoration:
                      task.isCompleted
                          ? TextDecoration
                              .lineThrough
                          : TextDecoration
                              .none,
                ),
              ),

              trailing: Row(
                mainAxisSize:
                    MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.edit,
                      color:
                          Colors.blue,
                    ),
                    onPressed: () {
                      goToTaskDetails(
                          task);
                    },
                  ),

                  IconButton(
                    icon: const Icon(
                      Icons.delete,
                      color:
                          Colors.red,
                    ),
                    onPressed: () {
                      removeTask(
                          index);
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),

      floatingActionButton:
          FloatingActionButton(
        onPressed: goToAddTask,
        tooltip: 'Add task',
        child:
            const Icon(Icons.add),
      ),
    );
  }
}
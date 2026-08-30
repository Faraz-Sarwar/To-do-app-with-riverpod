import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:riverpod_learning/model/task_model.dart';
import 'package:riverpod_learning/rivderpod/riverpod_logic.dart';

final taskProvider = StateNotifierProvider<TaskNotifier, List<TaskModel>>(
  (ref) => TaskNotifier(),
);

class Home extends ConsumerStatefulWidget {
  const Home({super.key});

  @override
  ConsumerState<Home> createState() => _HomeState();
}

class _HomeState extends ConsumerState<Home> {
  final taskController = TextEditingController();
  final editController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Riverpod learning'), centerTitle: true),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Consumer(
            builder: (context, ref, child) {
              final task = ref.watch(taskProvider);
              return task.isEmpty
                  ? Center(
                      child: Text(
                        'No tasks available',
                        style: TextStyle(fontSize: 24),
                      ),
                    )
                  : Expanded(
                      child: ListView.builder(
                        itemCount: task.length,
                        itemBuilder: (context, index) {
                          final currentTask = task[index];
                          return ListTile(
                            title: Text(
                              currentTask.task,
                              style: TextStyle(
                                decoration: currentTask.isComplete
                                    ? TextDecoration.lineThrough
                                    : null,
                              ),
                            ),
                            subtitle: IconButton(
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (_) {
                                    return AlertDialog(
                                      title: const Text('Edit task'),
                                      content: TextFormField(
                                        controller: editController,
                                        decoration: InputDecoration(
                                          enabledBorder: OutlineInputBorder(),
                                          focusedBorder: OutlineInputBorder(),
                                        ),
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () {
                                            Navigator.pop(context);
                                          },
                                          child: const Text('Cancel'),
                                        ),
                                        TextButton(
                                          style: TextButton.styleFrom(
                                            foregroundColor: Colors.white,
                                            backgroundColor: Colors.blue,
                                          ),
                                          onPressed: () {
                                            if (editController.text.isEmpty) {
                                              Navigator.pop(context);
                                            } else {
                                              ref
                                                  .read(taskProvider.notifier)
                                                  .edit(
                                                    currentTask.id,
                                                    editController.text,
                                                  );
                                              Navigator.pop(context);
                                              editController.clear();
                                            }
                                          },
                                          child: const Text('Edit'),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                              icon: const Icon(Icons.edit),
                            ),
                            leading: Checkbox(
                              value: currentTask.isComplete,
                              onChanged: (_) {
                                ref
                                    .read(taskProvider.notifier)
                                    .toggle(currentTask.id);
                              },
                            ),
                            trailing: IconButton(
                              onPressed: () {
                                ref
                                    .read(taskProvider.notifier)
                                    .removeTodo(currentTask.id);
                              },
                              icon: const Icon(Icons.delete),
                            ),
                          );
                        },
                      ),
                    );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Add a task'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: taskController,
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(),
                      focusedBorder: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    ref
                        .read(taskProvider.notifier)
                        .addTodo(
                          id: DateTime.now().microsecondsSinceEpoch.toString(),
                          task: taskController.text.trim(),
                        );
                    taskController.clear();
                    Navigator.pop(context);
                  },
                  child: Text('Add'),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text('Cancel'),
                ),
              ],
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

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

  @override
  Widget build(BuildContext context) {
    print('Build');
    return Scaffold(
      appBar: AppBar(title: const Text('Riverpod learning'), centerTitle: true),
      body: Column(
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
                            title: Text(currentTask.task),
                            subtitle: Text(currentTask.id),
                            leading: Checkbox(
                              value: currentTask.isComplete,
                              onChanged: (value) {
                                currentTask.isComplete = value!;
                              },
                            ),
                            trailing: IconButton(
                              onPressed: () {
                                print('Consumer build- Delete');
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
                    print('Add build');
                    ref
                        .read(taskProvider.notifier)
                        .addTodo(
                          DateTime.now().microsecondsSinceEpoch.toString(),
                          taskController.text,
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

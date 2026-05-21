import 'package:flutter_riverpod/legacy.dart';
import 'package:riverpod_learning/model/task_model.dart';

class TaskNotifier extends StateNotifier<List<TaskModel>> {
  TaskNotifier() : super([]);

  void addTodo(String id, String task) {
    state = [...state, TaskModel(id: id, task: task)];
  }

  void removeTodo(String id) {
    state = state.where((task) => task.id != id).toList();
  }

  void toggleTodo(String id) {
    state = [
      for (final task in state)
        if (task.id == id)
          task.copyWith(isComplete: !task.isComplete)
        else
          task,
    ];
  }
}

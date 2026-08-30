import 'package:flutter_riverpod/legacy.dart';
import 'package:riverpod_learning/model/task_model.dart';

class TaskNotifier extends StateNotifier<List<TaskModel>> {
  TaskNotifier() : super([]);

  void addTodo({required String id, required String task}) {
    state = [...state, TaskModel(id: id, task: task)];
  }

  void removeTodo(String id) {
    state = state.where((task) => task.id != id).toList();
  }

  void toggle(String id) {
    state = [
      for (final task in state)
        if (task.id == id)
          task.copyWith(isComplete: !task.isComplete)
        else
          task,
    ];
  }

  void edit(String id, String newTask) {
    state = [
      for (final item in state)
        if (item.id == id) item.copyWith(task: newTask) else item,
    ];
  }
}

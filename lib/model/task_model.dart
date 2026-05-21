class TaskModel {
  String id;
  String task;
  bool isComplete = false;

  TaskModel({required this.id, required this.task, this.isComplete = false});

  TaskModel copyWith({String? id, String? task, bool? isComplete}) {
    return TaskModel(
      id: id ?? this.id,
      task: task ?? this.task,
      isComplete: isComplete ?? this.isComplete,
    );
  }
}

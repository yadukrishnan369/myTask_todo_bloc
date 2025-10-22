import 'package:mytask/models/task_model.dart';

// abstract base class for all task events
abstract class TaskEvent {}

// load all tasks
class LoadTasks extends TaskEvent {}

// add a new task
class AddTask extends TaskEvent {
  final Task task;
  AddTask(this.task);
}

// update an existing task
class UpdateTask extends TaskEvent {
  final Task task;
  UpdateTask(this.task);
}

// delete a task
class DeleteTask extends TaskEvent {
  final String taskId;
  DeleteTask(this.taskId);
}

// toggle task completed
class ToggleTaskCompleted extends TaskEvent {
  final String taskId;
  final bool isCompleted;

  ToggleTaskCompleted(this.taskId, this.isCompleted);
}

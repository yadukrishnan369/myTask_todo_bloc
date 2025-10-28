import 'package:equatable/equatable.dart';
import 'package:mytask/models/task_model.dart';

// abstract base class for all task events
abstract class TaskEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

// load all tasks
class LoadTasks extends TaskEvent {}

// add a new task
class AddTask extends TaskEvent {
  final Task task;
  AddTask(this.task);

  @override
  List<Object?> get props => [task];
}

// update an existing task
class UpdateTask extends TaskEvent {
  final Task task;
  UpdateTask(this.task);

  @override
  List<Object?> get props => [task];
}

// delete a task
class DeleteTask extends TaskEvent {
  final String taskId;
  DeleteTask(this.taskId);

  @override
  List<Object?> get props => [taskId];
}

// toggle task completed
class ToggleTaskCompleted extends TaskEvent {
  final String taskId;
  final bool isCompleted;

  ToggleTaskCompleted(this.taskId, this.isCompleted);

  @override
  List<Object?> get props => [taskId, isCompleted];
}

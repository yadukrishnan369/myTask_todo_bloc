import 'package:mytask/models/task_model.dart';
import 'package:equatable/equatable.dart';

abstract class TaskEvent extends Equatable {
  const TaskEvent();

  @override
  List<Object?> get props => [];
}

// load all tasks
class LoadTasks extends TaskEvent {}

// add a new task
class AddTask extends TaskEvent {
  final Task task;
  const AddTask(this.task);

  @override
  List<Object?> get props => [task];
}

// update an existing task
class UpdateTask extends TaskEvent {
  final Task task;
  const UpdateTask(this.task);

  @override
  List<Object?> get props => [task];
}

// delete a task
class DeleteTask extends TaskEvent {
  final String taskId;
  const DeleteTask(this.taskId);

  @override
  List<Object?> get props => [taskId];
}

// toggle task completed
class ToggleTaskCompleted extends TaskEvent {
  final String taskId;
  final bool isCompleted;

  const ToggleTaskCompleted(this.taskId, this.isCompleted);

  @override
  List<Object?> get props => [taskId, isCompleted];
}

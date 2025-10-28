import 'package:mytask/models/task_model.dart';
import 'package:equatable/equatable.dart';

// bbstract base class for task states
abstract class TaskState extends Equatable {
  @override
  List<Object?> get props => [];
}

// loading state
class TaskLoading extends TaskState {}

// loaded state with list of tasks
class TaskLoaded extends TaskState {
  final List<Task> tasks;
  TaskLoaded(this.tasks);

  @override
  List<Object?> get props => [tasks];
}

// error state
class TaskError extends TaskState {
  final String message;
  TaskError(this.message);

  @override
  List<Object?> get props => [message];
}

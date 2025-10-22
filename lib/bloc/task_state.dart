import 'package:mytask/models/task_model.dart';

// bbstract base class for task states
abstract class TaskState {}

// loading state
class TaskLoading extends TaskState {}

// loaded state with list of tasks
class TaskLoaded extends TaskState {
  final List<Task> tasks;
  TaskLoaded(this.tasks);
}

// error state
class TaskError extends TaskState {
  final String message;
  TaskError(this.message);
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytask/bloc/task_event.dart';
import 'package:mytask/bloc/task_state.dart';
import 'package:mytask/models/task_model.dart';
import 'package:mytask/repository/task_repository.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final TaskRepository repository;

  TaskBloc({required this.repository}) : super(TaskLoading()) {
    // load tasks
    on<LoadTasks>((event, emit) async {
      emit(TaskLoading());
      try {
        final tasks = await repository.getTask();
        emit(TaskLoaded(tasks));
      } catch (e) {
        emit(TaskError(e.toString()));
      }
    });

    // add task
    on<AddTask>((event, emit) async {
      if (state is TaskLoaded) {
        final currentState = state as TaskLoaded;

        // update UI instantly
        final updatedTasks = List<Task>.from(currentState.tasks)
          ..add(event.task);
        emit(TaskLoaded(updatedTasks));

        try {
          // call API to save task
          final newTask = await repository.addTask(event.task);

          // replace temporary task
          final finalTasks =
              updatedTasks
                  .map((t) => t.id == event.task.id ? newTask : t)
                  .toList();
          emit(TaskLoaded(finalTasks));
        } catch (e) {
          // if API fails, revert UI
          emit(TaskLoaded(currentState.tasks));
          emit(TaskError('Failed to add task: $e'));
        }
      }
    });

    // update task
    on<UpdateTask>((event, emit) async {
      if (state is TaskLoaded) {
        final currentState = state as TaskLoaded;

        // update UI instantly
        final updatedTasks =
            currentState.tasks
                .map((t) => t.id == event.task.id ? event.task : t)
                .toList();
        emit(TaskLoaded(updatedTasks));

        try {
          // call API to save changes
          await repository.updateTask(event.task);
        } catch (e) {
          // if API fails, revert to old state
          emit(TaskLoaded(currentState.tasks));
          emit(TaskError('Failed to update task: $e'));
        }
      }
    });

    // delete task
    on<DeleteTask>((event, emit) async {
      if (state is TaskLoaded) {
        final currentState = state as TaskLoaded;
        try {
          await repository.deleteTask(event.taskId);
          final updatedTasks =
              currentState.tasks.where((t) => t.id != event.taskId).toList();
          emit(TaskLoaded(updatedTasks));
        } catch (e) {
          emit(TaskError(e.toString()));
        }
      }
    });

    // toggle task completed
    on<ToggleTaskCompleted>((event, emit) async {
      if (state is TaskLoaded) {
        final currentState = state as TaskLoaded;
        // update UI instantly
        final updatedTasks =
            currentState.tasks.map((t) {
              return t.id == event.taskId
                  ? t.copyWith(isCompleted: event.isCompleted)
                  : t;
            }).toList();
        emit(TaskLoaded(updatedTasks));

        try {
          // call API to save changes
          final taskToUpdate = updatedTasks.firstWhere(
            (t) => t.id == event.taskId,
          );
          await repository.updateTask(taskToUpdate);
        } catch (e) {
          // if API fails, revert
          emit(TaskError('Failed to update task'));
          emit(TaskLoaded(currentState.tasks));
        }
      }
    });
  }
}

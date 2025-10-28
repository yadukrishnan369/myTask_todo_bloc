import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';
part 'task_model.g.dart';

@JsonSerializable()
class Task extends Equatable {
  final String id;
  final String title;
  final String? description;
  @JsonKey(name: 'isCompleted')
  final bool isCompleted;

  const Task({
    required this.id,
    required this.title,
    this.description,
    this.isCompleted = false,
  });

  @override
  List<Object?> get props => [id, title, description, isCompleted];

  // from json - convert json data to dart object
  factory Task.fromJson(Map<String, dynamic> json) {
    return _$TaskFromJson(json);
  }

  // to json data - convert dart object to json data
  Map<String, dynamic> toJson() {
    return _$TaskToJson(this);
  }

  // copyWith method for easilty modify a task
  Task copyWith({
    String? id,
    String? title,
    String? description,
    bool? isCompleted,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

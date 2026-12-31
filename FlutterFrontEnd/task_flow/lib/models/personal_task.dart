import 'package:task_flow/models/task_tag.dart';

class PersonalTask {
  final int id;
  final bool completed;
  final String description;
  final String recurring;
  final List<TaskTag> tags;
  final DateTime? created;
  final DateTime? deadline;
  final DateTime? lastUpdated;

  const PersonalTask({
    required this.id,
    required this.completed,
    required this.description,
    required this.recurring,
    this.tags = const [],
    this.created,
    this.deadline,
    this.lastUpdated,
  });

  PersonalTask copyWith({
    bool? completed,
    String? description,
    String? recurring,
    List<TaskTag>? tags,
    DateTime? deadline,
    DateTime? lastUpdated,
  }) {
    return PersonalTask(
      id: id,
      completed: completed ?? this.completed,
      description: description ?? this.description,
      recurring: recurring ?? this.recurring,
      tags: tags ?? this.tags,
      created: created,
      deadline: deadline ?? this.deadline,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }
}

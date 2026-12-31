import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task_flow/models/personal_task.dart';
import 'package:task_flow/models/task_tag.dart';

final taskProvider = AsyncNotifierProvider<TaskNotifier, List<PersonalTask>>(
  TaskNotifier.new,
);

/// Holds the list of tasks. `state` is the single source of truth:
/// every change assigns a *new* list to `state` so Riverpod rebuilds listeners.
/// See docs/task_provider.md for the reasoning.
class TaskNotifier extends AsyncNotifier<List<PersonalTask>> {
  @override
  Future<List<PersonalTask>> build() async {
    final now = DateTime.now();
    return [
      PersonalTask(
        id: 1,
        completed: false,
        description: "First test Task Riverpod",
        recurring: "None",
        tags: [TaskTag.work],
        created: now,
        deadline: now,
        lastUpdated: now,
      ),
      PersonalTask(
        id: 2,
        completed: false,
        description: "Another test Task Riverpod",
        recurring: "None",
        tags: [TaskTag.home, TaskTag.errands],
        created: now,
        deadline: now,
        lastUpdated: now,
      ),
      PersonalTask(
        id: 3,
        completed: false,
        description: "Last test Task Riverpod",
        recurring: "None",
        created: now,
        deadline: now,
        lastUpdated: now,
      ),
    ];
  }

  /// Flips `completed` on the task with the given [id].
  void toggleCompleted(int id) {
    final tasks = state.value;
    if (tasks == null) return;
    state = AsyncData([
      for (final t in tasks)
        if (t.id == id)
          t.copyWith(completed: !t.completed, lastUpdated: DateTime.now())
        else
          t,
    ]);
  }

  /// Replaces the task that has the same id as [updated].
  void updateTask(PersonalTask updated) {
    final tasks = state.value;
    if (tasks == null) return;
    state = AsyncData([
      for (final t in tasks)
        if (t.id == updated.id) updated else t,
    ]);
  }
}

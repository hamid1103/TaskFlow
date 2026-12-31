import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task_flow/models/personal_task.dart';
import 'package:task_flow/providers/task_provider.dart';

final selectTaskProvider = NotifierProvider<SelectTaskNotifier, int?>(
  SelectTaskNotifier.new,
);

/// Keeps track of which task is currently selected (e.g. for editing).
///
/// Only the task's *id* is stored, not a copy of the task. The actual task is
/// looked up in [taskProvider] by [selectedTaskProvider], so when the task is
/// edited or toggled elsewhere the selection shows the latest version instead
/// of a stale copy.
///
/// Selecting is synchronous, so this is a plain [Notifier] rather than an
/// [AsyncNotifier]; the async loading is already handled by [taskProvider].
class SelectTaskNotifier extends Notifier<int?> {
  @override
  int? build() => null; // null = nothing selected

  /// Marks [task] as the selected task.
  void select(PersonalTask task) => state = task.id;

  /// Clears the selection.
  void clear() => state = null;
}

/// The currently selected task, or `null` when nothing is selected, the task
/// list is still loading, or the selected task no longer exists.
final selectedTaskProvider = Provider<PersonalTask?>((ref) {
  final id = ref.watch(selectTaskProvider);
  if (id == null) return null;

  final tasks = ref.watch(taskProvider).value;
  if (tasks == null) return null;

  for (final t in tasks) {
    if (t.id == id) return t;
  }
  return null;
});

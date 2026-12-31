import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task_flow/providers/select_task_provider.dart';
import 'package:task_flow/providers/task_provider.dart';
import 'package:task_flow/components/task_edit_form.dart';
import 'package:task_flow/components/tag_chip.dart';

/// Right-hand pane of the desktop layout: shows the task selected in the list,
/// and switches to an inline editor (instead of navigating to a new screen).
class TaskDetailPane extends ConsumerStatefulWidget {
  const TaskDetailPane({super.key});

  @override
  ConsumerState<TaskDetailPane> createState() => _TaskDetailPaneState();
}

class _TaskDetailPaneState extends ConsumerState<TaskDetailPane> {
  bool _editing = false;

  @override
  Widget build(BuildContext context) {
    // Leave edit mode whenever a different task (or none) is selected.
    ref.listen(selectTaskProvider, (prev, next) {
      if (prev != next && _editing) setState(() => _editing = false);
    });

    final task = ref.watch(selectedTaskProvider);
    final text = Theme.of(context).textTheme;

    if (task == null) {
      return Center(
        child: Text("Select a task to see its details", style: text.bodyMedium),
      );
    }

    if (_editing) {
      return TaskEditForm(
        key: ValueKey(task.id),
        task: task,
        onCancel: () => setState(() => _editing = false),
        onSave: (updated) {
          ref.read(taskProvider.notifier).updateTask(updated);
          setState(() => _editing = false);
        },
      );
    }

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Row(
            children: [
              Expanded(child: Text("Task Details", style: text.titleMedium)),
              IconButton(
                tooltip: "Edit",
                icon: const Icon(Icons.edit),
                onPressed: () => setState(() => _editing = true),
              ),
              IconButton(
                tooltip: "Close",
                icon: const Icon(Icons.close),
                onPressed: () => ref.read(selectTaskProvider.notifier).clear(),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(task.description, style: text.headlineSmall),
          const SizedBox(height: 12),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            title: const Text("Completed"),
            value: task.completed,
            onChanged: (_) =>
                ref.read(taskProvider.notifier).toggleCompleted(task.id),
          ),
          _DetailRow("Recurring", task.recurring),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: [
                SizedBox(width: 110, child: Text("Tags", style: text.labelLarge)),
                Expanded(
                  child: task.tags.isEmpty
                      ? Text("—", style: text.bodyMedium)
                      : Align(
                          alignment: Alignment.centerLeft,
                          child: TagChips(task.tags),
                        ),
                ),
              ],
            ),
          ),
          _DetailRow("Deadline", _formatDate(task.deadline)),
          _DetailRow("Created", _formatDate(task.created)),
          _DetailRow("Last updated", _formatDate(task.lastUpdated)),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow(this.label, this.value);
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(width: 110, child: Text(label, style: text.labelLarge)),
          Expanded(child: Text(value, style: text.bodyMedium)),
        ],
      ),
    );
  }
}

String _formatDate(DateTime? date) {
  if (date == null) return "—";
  String two(int n) => n.toString().padLeft(2, '0');
  return "${date.year}-${two(date.month)}-${two(date.day)} "
      "${two(date.hour)}:${two(date.minute)}";
}

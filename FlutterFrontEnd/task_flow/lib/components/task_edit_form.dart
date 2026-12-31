import 'package:flutter/material.dart';
import 'package:task_flow/models/personal_task.dart';
import 'package:task_flow/models/task_tag.dart';
import 'package:task_flow/taskflow_theme.dart';

/// Recurrence options, matching the backend's `RecurringType` enum.
const recurringOptions = ["None", "Daily", "Weekly", "BiWeekly", "Monthly"];

/// Inline form for editing a [PersonalTask].
///
/// Holds its own draft state; nothing is written anywhere until the user
/// presses Save, at which point [onSave] receives the updated task.
/// Give it a `ValueKey(task.id)` so the draft resets when another task is
/// shown.
class TaskEditForm extends StatefulWidget {
  const TaskEditForm({
    super.key,
    required this.task,
    required this.onSave,
    required this.onCancel,
  });

  final PersonalTask task;
  final ValueChanged<PersonalTask> onSave;
  final VoidCallback onCancel;

  @override
  State<TaskEditForm> createState() => _TaskEditFormState();
}

class _TaskEditFormState extends State<TaskEditForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _description;
  late String _recurring;
  late Set<TaskTag> _tags;
  late DateTime? _deadline;

  @override
  void initState() {
    super.initState();
    _description = TextEditingController(text: widget.task.description);
    _recurring = recurringOptions.contains(widget.task.recurring)
        ? widget.task.recurring
        : recurringOptions.first;
    _deadline = widget.task.deadline;
    _tags = widget.task.tags.toSet();
  }

  @override
  void dispose() {
    _description.dispose();
    super.dispose();
  }

  Future<void> _pickDeadline() async {
    final now = DateTime.now();
    final initial = _deadline ?? now;
    final date = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 10),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
    );
    if (!mounted) return;
    setState(() {
      _deadline = DateTime(
        date.year,
        date.month,
        date.day,
        time?.hour ?? initial.hour,
        time?.minute ?? initial.minute,
      );
    });
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    widget.onSave(
      widget.task.copyWith(
        description: _description.text.trim(),
        recurring: _recurring,
        // Keep the enum's order so tags always show in the same order.
        tags: [for (final t in TaskTag.values) if (_tags.contains(t)) t],
        deadline: _deadline,
        lastUpdated: DateTime.now(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          Text("Edit Task", style: text.titleMedium),
          const SizedBox(height: 16),
          TextFormField(
            controller: _description,
            autofocus: true,
            decoration: const InputDecoration(
              labelText: "Description",
              border: OutlineInputBorder(),
            ),
            validator: (v) => (v == null || v.trim().isEmpty)
                ? "Description can't be empty"
                : null,
            onFieldSubmitted: (_) => _save(),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            initialValue: _recurring,
            decoration: const InputDecoration(
              labelText: "Recurring",
              border: OutlineInputBorder(),
            ),
            items: [
              for (final r in recurringOptions)
                DropdownMenuItem(value: r, child: Text(r)),
            ],
            onChanged: (v) => setState(() => _recurring = v ?? _recurring),
          ),
          const SizedBox(height: 16),
          Text("Tags", style: text.labelLarge),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final tag in TaskTag.values)
                FilterChip(
                  label: Text(tag.apiName),
                  selected: _tags.contains(tag),
                  selectedColor: TaskflowColors.tint(tag.color(context.tf)),
                  checkmarkColor: tag.color(context.tf),
                  onSelected: (on) => setState(
                    () => on ? _tags.add(tag) : _tags.remove(tag),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: _pickDeadline,
            icon: const Icon(Icons.event),
            label: Text(
              _deadline == null ? "Set deadline" : _formatDate(_deadline!),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: .end,
            children: [
              TextButton(
                onPressed: widget.onCancel,
                child: const Text("Cancel"),
              ),
              const SizedBox(width: 8),
              FilledButton(onPressed: _save, child: const Text("Save")),
            ],
          ),
        ],
      ),
    );
  }
}

String _formatDate(DateTime date) {
  String two(int n) => n.toString().padLeft(2, '0');
  return "${date.year}-${two(date.month)}-${two(date.day)} "
      "${two(date.hour)}:${two(date.minute)}";
}

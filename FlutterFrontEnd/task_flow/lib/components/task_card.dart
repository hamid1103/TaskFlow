import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task_flow/components/tag_chip.dart';
import 'package:task_flow/models/personal_task.dart';
import 'package:task_flow/providers/screen_layout_provider.dart';
import 'package:task_flow/providers/select_task_provider.dart';
import 'package:task_flow/providers/task_provider.dart';
import 'package:task_flow/screens/task_details.dart';

class TaskCard extends ConsumerWidget {
  const TaskCard(this.task, {super.key});
  final PersonalTask task;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final layout = ref.watch(screenLayoutProvider);
    return switch (layout) {
      ScreenLayout.desktop => _buildDesktop(context, ref),
      ScreenLayout.mobile => _buildMobile(context, ref),
    };
  }

  Widget _buildDesktop(BuildContext context, WidgetRef ref) {
    final isSelected = ref.watch(
      selectTaskProvider.select((id) => id == task.id),
    );
    final colors = Theme.of(context).colorScheme;
    return Card.outlined(
      clipBehavior: .hardEdge,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isSelected ? colors.primary : colors.outlineVariant,
          width: isSelected ? 2 : 1,
        ),
      ),
      child: InkWell(
        splashColor: Colors.blue.withAlpha(30),
        onTap: () => ref.read(selectTaskProvider.notifier).select(task),
        child: Column(
          children: [
            Row(
              children: [
                Checkbox(
                  value: task.completed,
                  onChanged: (_) =>
                      ref.read(taskProvider.notifier).toggleCompleted(task.id),
                ),
                Expanded(child: Text(task.description)),
                if (task.tags.isNotEmpty) ...[
                  TagChips(task.tags),
                  const SizedBox(width: 12),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMobile(BuildContext context, WidgetRef ref) {
    return Card(
      clipBehavior: .hardEdge,
      child: InkWell(
        splashColor: Colors.blue.withAlpha(30),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (context) => TaskDetails(task),
            ),
          );
        },
        child: Padding(
          padding: EdgeInsetsGeometry.all(6),
          child: Row(
            children: [
              Checkbox(
                value: task.completed,
                onChanged: (_) =>
                    ref.read(taskProvider.notifier).toggleCompleted(task.id),
              ),
              Expanded(child: Text(task.description)),
              if (task.tags.isNotEmpty) ...[
                TagChips(task.tags),
                const SizedBox(width: 6),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

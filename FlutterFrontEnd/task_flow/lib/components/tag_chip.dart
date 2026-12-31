import 'package:flutter/material.dart';
import 'package:task_flow/models/task_tag.dart';
import 'package:task_flow/taskflow_theme.dart';

/// Small read-only badge showing a [TaskTag] in its theme colour.
class TagChip extends StatelessWidget {
  const TagChip(this.tag, {super.key});
  final TaskTag tag;

  @override
  Widget build(BuildContext context) {
    final color = tag.color(context.tf);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: TaskflowColors.tint(color),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        tag.apiName,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(color: color),
      ),
    );
  }
}

/// A row of [TagChip]s that wraps onto the next line when it runs out of room.
class TagChips extends StatelessWidget {
  const TagChips(this.tags, {super.key});
  final List<TaskTag> tags;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 4,
      runSpacing: 4,
      children: [for (final tag in tags) TagChip(tag)],
    );
  }
}

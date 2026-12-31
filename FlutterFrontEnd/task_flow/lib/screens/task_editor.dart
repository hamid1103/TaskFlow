import 'package:flutter/material.dart';
import 'package:task_flow/models/personal_task.dart';

class TaskEditor extends StatefulWidget {
  const TaskEditor(this.task, {super.key});
  final PersonalTask task;
  @override
  State<StatefulWidget> createState() => _TaskEditorState();
}

class _TaskEditorState extends State<TaskEditor> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(widget.task.description),
        actions: [
          Padding(
            padding: EdgeInsetsGeometry.only(right: 6),
            child: TextButton(onPressed: () {}, child: Text("Save")),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: .start,
        children: [
          Text("Editting: ${widget.task.description}"),
        ],
      ),
    );
  }
}

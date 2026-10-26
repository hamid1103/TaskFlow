import 'package:flutter/material.dart';

class TaskEditor extends StatefulWidget {
  const TaskEditor(this.title, {super.key});
  final String title;
  @override
  State<StatefulWidget> createState() => _TaskEditorState();
}

class _TaskEditorState extends State<TaskEditor> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        crossAxisAlignment: .start,
        children: [
          Text("Editting: ${widget.title}"),
        ],
      ),
    );
  }
}

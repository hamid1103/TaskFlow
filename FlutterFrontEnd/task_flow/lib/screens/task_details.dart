import 'package:flutter/material.dart';
import 'package:task_flow/models/personal_task.dart';
import 'package:task_flow/screens/task_editor.dart';
import 'package:task_flow/taskflow_theme.dart';

//TO:DO Prevent double written lines. For prototyping is okay...
const largeScreenMinWidth = 800;

class TaskDetails extends StatefulWidget {
  //TO:DO Make a Task Data model to pass through
  const TaskDetails(this.task, {super.key});

  final PersonalTask task;

  @override
  State<StatefulWidget> createState() => _TaskDetailsState();
}

class _TaskDetailsState extends State<TaskDetails> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Scaffold(
          appBar: AppBar(
            title: Text(widget.task.description),
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (context) => TaskEditor(widget.task),
                    ),
                  );
                },
                icon: Icon(Icons.edit),
              ),
              Text("Task Details"),
              Text(
                widget.task.description,
                style: TaskflowTheme.dark.textTheme.headlineSmall,
              ),
            ],
          ),
        );
      },
    );
  }
}

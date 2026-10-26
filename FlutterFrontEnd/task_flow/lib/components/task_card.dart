import 'package:flutter/material.dart';
import 'package:task_flow/screens/task_details.dart';

//TO:DO Prevent double written lines. For prototyping is okay...
const largeScreenMinWidth = 800;

class TaskCard extends StatefulWidget {
  const TaskCard(this.title, {super.key});
  final String title;

  @override
  State<StatefulWidget> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isLargeScreen = constraints.maxWidth > largeScreenMinWidth;
        if (isLargeScreen) {
          return Container(
            height: 40,
            decoration: BoxDecoration(
              color: Colors.amber,
              border: Border(
                top: BorderSide(color: Colors.grey, width: 5),
                bottom: BorderSide(color: Colors.grey, width: 5),
              ),
            ),
            child: Row(),
          );
        } else {
          return Card(
            clipBehavior: .hardEdge,
            child: InkWell(
              splashColor: Colors.blue.withAlpha(30),
              onTap: () {
                Navigator.of(
                  context,
                ).push(
                  MaterialPageRoute<void>(
                    builder: (context) => TaskDetails(widget.title),
                  ),
                );
              },
              child: Padding(
                padding: EdgeInsetsGeometry.all(6),
                child: Text(widget.title),
              ),
            ),
          );
        }
      },
    );
  }
}

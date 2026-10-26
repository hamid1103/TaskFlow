import 'package:flutter/material.dart';
import 'package:task_flow/components/task_card.dart';
import 'package:task_flow/mobile/settings_screen_mobile.dart';
import 'package:task_flow/taskflow_theme.dart';

class TaskListScreenMobile extends StatefulWidget {
  const TaskListScreenMobile({super.key});

  @override
  State<StatefulWidget> createState() => _TaskListScreenMobileState();
}

class _TaskListScreenMobileState extends State<TaskListScreenMobile> {
  final DateTime today = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: Column(
          children: [
            // Page Content

            // Header
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      "Header Text I Think",
                      style: TaskflowTheme.dark.textTheme.headlineLarge,
                    ),
                    Spacer(),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (context) => SettingsScreen(),
                              ),
                            );
                          },
                          icon: Icon(Icons.settings),
                        ),
                      ],
                    ),
                  ],
                ),
                Text(
                  "${today.year} - ${today.month} - ${today.day}",
                  style: TaskflowTheme.dark.textTheme.headlineMedium,
                ),
              ],
            ),

            //Row (tabs)
            Padding(
              padding: EdgeInsetsGeometry.directional(top: 3),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    spacing: 12,
                    children: [
                      // Reminder: taskflow_theme.dart's DARK Theme implemented in main.dart
                      TextButton(onPressed: () {}, child: Text("All")),
                      TextButton(onPressed: () {}, child: Text("Today")),
                      TextButton(onPressed: () {}, child: Text("Upcoming")),
                    ],
                  ),
                  Padding(
                    padding: EdgeInsetsGeometry.directional(top: 4),
                    child: TextButton(
                      onPressed: () {},
                      child: Text("Deadline"),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 10),

            //expanded > listView
            Expanded(
              child:
                  //Listview with spacing. Requires builder setup and itemCount
                  //This creates 25 Taskcards. Need to find a way to make this dynamic (react to my data) or just make my own implementation.
                  ListView.separated(
                    itemBuilder: (context, index) =>
                        TaskCard("Task Test $index"),
                    separatorBuilder: (context, index) => SizedBox(
                      height: 10,
                    ),
                    //Find a way to automate this value
                    itemCount: 25,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

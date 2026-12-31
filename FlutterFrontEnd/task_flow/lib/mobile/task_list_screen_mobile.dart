import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task_flow/components/task_card.dart';
import 'package:task_flow/mobile/settings_screen_mobile.dart';
import 'package:task_flow/models/personal_task.dart';
import 'package:task_flow/providers/task_provider.dart';
import 'package:task_flow/screens/task_editor.dart';
import 'package:task_flow/taskflow_theme.dart';

class TaskListScreenMobile extends ConsumerStatefulWidget {
  const TaskListScreenMobile({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _TaskListScreenMobileState();
}

class _TaskListScreenMobileState extends ConsumerState<TaskListScreenMobile> {
  final DateTime today = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final AsyncValue<List<PersonalTask>> tasksAsync = ref.watch(taskProvider);

    return tasksAsync.when(
      data: (tasks) => Scaffold(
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
                        "Taskflow",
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
                child: ListView.separated(
                  itemBuilder: (context, index) => TaskCard(tasks[index]),
                  separatorBuilder: (context, index) => SizedBox(
                    height: 10,
                  ),
                  //Find a way to automate this value
                  itemCount: tasks.length,
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton.large(
          onPressed: () {
            Navigator.of(
              context,
            ).push(
              MaterialPageRoute<void>(
                builder: (context) => TaskEditor(
                  PersonalTask(
                    id: 0,
                    completed: false,
                    description: "",
                    recurring: "None",
                    created: DateTime.now(),
                    deadline: DateTime.now(),
                    lastUpdated: DateTime.now(),
                  ),
                ),
              ),
            );
          },
          child: const Icon(Icons.add),
        ),
      ),
      error: (e, st) => Text("Error: $e"),
      loading: () => const CircularProgressIndicator(),
    );
  }
}

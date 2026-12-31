import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task_flow/components/task_card.dart';
import 'package:task_flow/components/task_detail_pane.dart';
import 'package:task_flow/models/personal_task.dart';
import 'package:task_flow/providers/task_provider.dart';
import 'package:task_flow/taskflow_theme.dart';

class DesktopLayout extends ConsumerStatefulWidget {
  const DesktopLayout({super.key});

  @override
  ConsumerState<DesktopLayout> createState() => _DesktopLayoutState();
}

class _DesktopLayoutState extends ConsumerState<DesktopLayout> {
  @override
  Widget build(BuildContext context) {
    final AsyncValue<List<PersonalTask>> tasksAsync = ref.watch(taskProvider);

    return tasksAsync.when(
      loading: () => Text("Loading..."),
      error: (error, stackTrace) => Text("Error: $error"),
      data: (data) => Scaffold(
        body: Row(
          children: [
            SizedBox(
              width: 320,
              child: Padding(
                padding: EdgeInsetsGeometry.all(6),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: TaskflowTheme.dark.colorScheme.primary,
                            border: Border.all(
                              width: 2,
                            ),
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                          child: Center(
                            child: Padding(
                              padding: EdgeInsetsGeometry.all(4),
                              child: Text(
                                "T",
                                style:
                                    TaskflowTheme.dark.textTheme.displaySmall,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsGeometry.directional(start: 12),
                          child: Text(
                            "Taskflow",
                            style: TaskflowTheme.dark.textTheme.displayMedium,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: Padding(
                        padding: EdgeInsetsGeometry.directional(
                          top: 12,
                        ),
                        child: FilledButton(
                          onPressed: () {},
                          child: Text("+ New Task"),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: TextButton(
                        onPressed: () {},
                        child: Row(
                          children: [
                            Icon(Icons.list),
                            Text("All Tasks"),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: TextButton(
                        onPressed: () {},
                        child: Row(
                          children: [
                            Icon(Icons.sunny),
                            Text("Today"),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: TextButton(
                        onPressed: () {},
                        child: Row(
                          children: [
                            Icon(Icons.calendar_month),
                            Text("Upcoming"),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(width: 1, color: TaskflowTheme.dark.dividerColor),
            Expanded(
              child: Padding(
                padding: EdgeInsetsGeometry.all(8),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Row(
                      mainAxisAlignment: .spaceAround,
                      children: [
                        Text("All Tasks"),
                        Text("Searchbar here"),
                        IconButton(onPressed: () {}, icon: Icon(Icons.sort)),
                      ],
                    ),
                    Text(
                      "${data.length} Tasks",
                      style: TaskflowTheme.dark.textTheme.headlineLarge,
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: data.length,
                        itemBuilder: (BuildContext context, int index) {
                          return Padding(
                            padding: EdgeInsetsGeometry.directional(
                              top: 8,
                            ),
                            child: TaskCard(data[index]),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(width: 1, color: TaskflowTheme.dark.dividerColor),
            SizedBox(
              width: 320,
              child: TaskDetailPane(),
            ),
          ],
        ),
      ),
    );
  }
}

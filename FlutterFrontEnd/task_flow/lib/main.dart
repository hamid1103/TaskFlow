import 'package:flutter/material.dart';
import 'package:task_flow/desktop_layout.dart';
import 'package:task_flow/mobile/task_list_screen_mobile.dart';
import 'package:task_flow/taskflow_theme.dart';

const largeScreenMinWidth = 800;

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      color: TaskflowTheme.dark.primaryColor,
      theme: TaskflowTheme.light,
      darkTheme: TaskflowTheme.dark,
      themeMode: ThemeMode.dark,
      home: AdaptiveLayout(),
    );
  }
}

class AdaptiveLayout extends StatefulWidget {
  const AdaptiveLayout({super.key});

  @override
  State<AdaptiveLayout> createState() => _AdaptiveLayoutState();
}

class _AdaptiveLayoutState extends State<AdaptiveLayout> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isLargeScreen = constraints.maxWidth > largeScreenMinWidth;

        if (isLargeScreen) {
          return DesktopLayout();
        } else {
          return TaskListScreenMobile();
        }
      },
    );
  }
}

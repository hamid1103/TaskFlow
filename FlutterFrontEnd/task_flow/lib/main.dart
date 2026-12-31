import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task_flow/desktop_layout.dart';
import 'package:task_flow/mobile/task_list_screen_mobile.dart';
import 'package:task_flow/providers/screen_layout_provider.dart';
import 'package:task_flow/taskflow_theme.dart';

void main() {
  runApp(ProviderScope(child: MainApp()));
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

class AdaptiveLayout extends ConsumerWidget {
  const AdaptiveLayout({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return switch (ref.watch(screenLayoutProvider)) {
      ScreenLayout.desktop => DesktopLayout(),
      ScreenLayout.mobile => TaskListScreenMobile(),
    };
  }
}

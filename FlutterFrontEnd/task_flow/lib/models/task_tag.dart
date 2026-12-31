import 'dart:ui';

import 'package:task_flow/taskflow_theme.dart';

/// Tags a task can have, matching the backend's `TaskTag` enum.
///
/// The backend sends and expects them as strings ("Work", "Home", ...),
/// which is what [apiName] and [TaskTag.fromApi] convert to and from.
enum TaskTag {
  work("Work"),
  personal("Personal"),
  home("Home"),
  errands("Errands"),
  school("School");

  const TaskTag(this.apiName);

  /// The name the backend uses; also fine to show in the UI.
  final String apiName;

  /// Parses a backend tag name. Returns null for names this app doesn't know,
  /// so a newer backend can't crash an older app.
  static TaskTag? fromApi(String name) {
    for (final tag in values) {
      if (tag.apiName == name) return tag;
    }
    return null;
  }

  /// Parses the `tags` array from the backend's task JSON.
  static List<TaskTag> listFromApi(List<dynamic>? names) => [
    for (final name in names ?? const []) ?fromApi(name as String),
  ];

  /// This tag's colour from the theme.
  Color color(TaskflowColors tf) => switch (this) {
    TaskTag.work => tf.tagWork,
    TaskTag.personal => tf.tagPersonal,
    TaskTag.home => tf.tagHome,
    TaskTag.school => tf.tagSchool,
    TaskTag.errands => tf.tagErrands,
  };
}

# Taskflow Flutter: review before finishing the desktop layout

**Date:** 2026-11-18
**Scope:** `FlutterFrontEnd/task_flow/lib/**`, `pubspec.yaml` (working tree, including uncommitted changes)
**`flutter analyze`:** 1 info (`empty_constructor_bodies` in `personal_task.dart:18`)

Overall, the base is solid for a prototype. The theme file is thorough, the Riverpod setup works, and the mobile flow (list, details, editor) hangs together. Most of the points below are about **state and structure**. They are worth sorting out *before* the desktop layout grows, because the desktop's three-pane design needs shared "selected task" and "active filter" state that the current setup doesn't have yet.

---

## 1. Fix these before building more of the desktop layout

### 1.1 Lift filter and selection state into Riverpod
The desktop will need:
- an **active filter** (All / Today / Upcoming), used by the sidebar *and* the list header,
- a **selected task**, set by the list and shown in the right-hand detail pane,
- a **search query**.

Right now none of this exists, and `rightSide` in `desktop_layout.dart:15` is a local bool that nothing toggles. If you put this state in providers, mobile and desktop can share it:

```dart
enum TaskFilter { all, today, upcoming }

final taskFilterProvider = NotifierProvider<TaskFilterNotifier, TaskFilter>(TaskFilterNotifier.new);
final selectedTaskIdProvider = NotifierProvider<SelectedTaskNotifier, int?>(SelectedTaskNotifier.new);
final searchQueryProvider = NotifierProvider<SearchQueryNotifier, String>(SearchQueryNotifier.new);

// Derived: the list both layouts render
final visibleTasksProvider = Provider<AsyncValue<List<PersonalTask>>>((ref) {
  final filter = ref.watch(taskFilterProvider);
  final query  = ref.watch(searchQueryProvider);
  return ref.watch(taskProvider).whenData((tasks) => /* filter + search */);
});
```

The detail pane then becomes `selectedId == null ? empty state : TaskDetailPane(id)`, which replaces the `rightSide` bool.

### 1.2 `taskProvider` can't support create/edit as written
`task_provider.dart` is a `FutureProvider` that returns a hard-coded list. That's fine for mock data, but the editor's **Save** button (and the desktop **+ New Task** button) have nowhere to write to. Switch to an `AsyncNotifierProvider` with `add` / `update` / `toggleCompleted` methods now. Later you can replace the mock list with your .NET API calls without touching the UI.

### 1.3 Screens hold a snapshot of the task instead of watching it
`TaskDetails(task)` and `TaskEditor(task)` receive a `PersonalTask` object. Once editing works, the details screen will keep showing the old values after a save. Pass the **id** and `ref.watch` the task from the provider instead. On desktop this matters even more, because the detail pane stays on screen while the list changes.

### 1.4 Use `Theme.of(context)`, not `TaskflowTheme.dark`
Used in `desktop_layout.dart`, `task_list_screen_mobile.dart` and `task_details.dart`.
- `TaskflowTheme.dark` is a **getter** that calls `_build(...)`. Every access builds a full new `ThemeData`, including the GoogleFonts text theme, on every rebuild.
- It also hard-wires the dark theme, so the light theme and a future Settings > Appearance toggle will have no effect on these widgets.

```dart
final theme = Theme.of(context);
Text('Taskflow', style: theme.textTheme.displayMedium);
Container(color: theme.colorScheme.primary);
final tf = context.tf; // your existing extension for priority/tag colors
```

---

## 2. Desktop layout (`desktop_layout.dart`)

| Line | Issue | Suggestion |
|---|---|---|
| 21–24 | `when` wraps the whole `Scaffold`, so loading and error states show a bare `Text` with no `Material` ancestor (you get yellow-underlined debug text) and no sidebar. | Always build the shell (sidebar and panes). Only call `.when` inside the task-list pane. |
| 72, 83, 98, 113 | Every `onPressed: () {}` is a no-op, and nothing shows which filter is active. | Drive them from `taskFilterProvider` (1.1) and highlight the selected item. |
| 80–121 | The three nav buttons are copy-pasted, and there's no gap between icon and label. | Extract a `_SidebarItem(icon, label, filter)` widget, or use `NavigationRail` / `NavigationDrawer`. Your theme already styles `navigationRailTheme`. |
| 126 | `Container(width: 1, color: Colors.amber)` is a hard-coded color. | `const VerticalDivider(width: 1)`. It picks up `dividerTheme`. |
| 134–135 | The header title and "Searchbar here" are placeholders. | Title from the active filter. Use `SearchBar` or `TextField` writing to `searchQueryProvider`. |
| 139 | `Text("0 Tasks")` is hard-coded. | `'${tasks.length} tasks'`. |
| 144 | List items are plain `Text`. | Use a dedicated `TaskRowDesktop` (see 3.1) with `onTap: select task`. |
| 151–154 | A `SizedBox(width: 0)` that still holds a `Text` makes the text wrap one character per line and paint outside the box. | `if (selectedId != null) SizedBox(width: 320, child: TaskDetailPane(...))`, or use `AnimatedSize` / `AnimatedContainer` with `ClipRect` if you want the panel to slide in. |
| 30, 57, … | No `const` constructors anywhere. | Add `const` where possible (`const SizedBox(height: 10)`, `const Icon(...)`). |

**Structure suggestion:** the file will grow quickly. Split it into `desktop/desktop_layout.dart` (only the Row shell), `desktop/sidebar.dart`, `desktop/task_list_pane.dart` and `desktop/task_detail_pane.dart`. That mirrors your `mobile/` folder.

**Reuse:** pull the body of `TaskDetails` out into a `TaskDetailsView` with no `Scaffold`. Mobile wraps it in a `Scaffold` and `AppBar`, and desktop puts it straight into the right pane. The same approach works for the editor (a dialog or inline on desktop, a full page on mobile).

---

## 3. Shared components and screens

### 3.1 `TaskCard` should not decide its own layout (`task_card.dart`)
- The `LayoutBuilder` checks the **card's own width**, not the window width. In the desktop list pane (window − 320 px sidebar − 320 px detail pane), the card would only reach 800 px on very wide screens. Below that, desktop would show the mobile card, which pushes a full-screen route.
- The large-screen branch is an amber placeholder holding an empty `Row()`.
- **Suggestion:** remove the `LayoutBuilder`. Keep `TaskCard` mobile-only, and create a separate `TaskRowDesktop`. Each layout picks its own widget.

### 3.2 `largeScreenMinWidth` is defined three times
In `main.dart:7`, `task_card.dart:6` and `task_details.dart:7`, as the TODO already notes. Move it to `lib/breakpoints.dart` (or into `TaskflowTheme`) and import it. If 3.1 is applied, only `main.dart` needs it anyway.

### 3.3 Switching layout on resize
`AdaptiveLayout` swaps between two separate widget trees. If you open a task on mobile width (which pushes a route) and then widen the window, the mobile `TaskDetails` route stays on top of the desktop layout. That's acceptable for now, but keep it in mind. A common fix is to pop to the first route when you cross the breakpoint, or to use the same selected-task state (1.1) for both layouts so nothing important lives only in the route stack.

### 3.4 Smaller items
- `TaskDetails`, `TaskEditor`, `TaskCard` and `SettingsScreen` are `StatefulWidget`s with no state. Make them `StatelessWidget` (or `ConsumerWidget` once they watch providers).
- `createState()` returns `State<StatefulWidget>`. Use the precise type `State<TaskDetails>` so `widget.task` is typed.
- `task_details.dart:22`: the `LayoutBuilder` is unused.
- `task_editor.dart:28`: typo "Editting". The title is empty when creating a new task, so show "New task" instead.
- `TO:DO` isn't recognised by IDE TODO tools or lints. Write `TODO:` instead.

---

## 4. Mobile (`task_list_screen_mobile.dart`)
- Lines 132–133: the loading and error states return widgets with no `Scaffold` or `Center`. A bare `CircularProgressIndicator` inside the route's tight constraints gets stretched across the screen. Wrap them: `Scaffold(body: Center(child: ...))`. Better still, apply the same pattern as desktop and only switch the list area.
- Line 19: `today` is captured once when the state is created, so it goes stale if the app stays open past midnight. Compute it in `build` instead.
- Line 61: the date is formatted by hand (`2026 - 11 - 8`). Use `DateFormat` from `intl`, for example `DateFormat.yMMMMEEEEd()`.
- Lines 77–86: the filter buttons are no-ops. Hook them up to the same `taskFilterProvider` as desktop. `SegmentedButton` is already themed in your theme file and would fit well here.
- Lines 116–124: creating a "new" task with `id: 0` and 3× `DateTime.now()` is a workaround for the model's constructor. See section 5.

---

## 5. Model (`models/personal_task.dart`)
- **Positional parameters**, including a positional `bool`: `PersonalTask(0, false, "", "None", now, now, now)` is hard to read and easy to get in the wrong order. Note that the constructor order (`created, deadline, lastUpdated`) differs from the field order. Use named parameters:
  ```dart
  const PersonalTask({
    this.id,                 // null = not saved yet
    required this.description,
    this.completed = false,
    this.recurring = Recurrence.none,
    this.created,
    this.deadline,
    this.lastUpdated,
  });
  ```
- **Mutable fields:** make them `final` and add `copyWith`. Riverpod change detection and `==` comparisons rely on new instances, not mutation.
- `recurring` is a `String` with the value `"None"`. Use an `enum Recurrence { none, daily, weekly, monthly }` and match whatever your .NET `Task` model exposes.
- Add `fromJson` / `toJson` now, or `freezed` + `json_serializable` if you're fine with code generation, because you'll need them as soon as you call the backend.
- `) {}` → `);` (the analyzer info).

---

## 6. Housekeeping
- `pubspec.yaml`: `material_ui: ^1.2.0` isn't imported anywhere. Remove it unless you plan to use it.
- `main.dart:8`: `helloWorldProvider` is left over from the Riverpod tutorial. Remove it.
- `main.dart:11`: `ProviderScope(child: const MainApp())`. Also `home: const AdaptiveLayout()`.
- `main.dart:30`: `AdaptiveLayout` doesn't need to be stateful.
- `pubspec.yaml`: the description is still "A new Flutter project."
- There's no `test/` directory. A couple of widget tests now (for example "desktop shows sidebar at 1200 px, mobile list at 400 px" via `tester.view.physicalSize`) would catch layout regressions cheaply as you finish the desktop layout.
- The theme header comment says the design is dark-only and `themeMode` is fixed to `ThemeMode.dark`. Once 1.4 is done, wiring the Settings toggle to a `themeModeProvider` is only a few lines.

---

## Suggested order
1. Model cleanup (5), then `AsyncNotifier` task provider (1.2), then filter/selection/search providers (1.1).
2. Replace `TaskflowTheme.dark.*` with `Theme.of(context)` everywhere (1.4).
3. Split desktop into sidebar / list pane / detail pane. Extract `TaskDetailsView` and `TaskRowDesktop` (2, 3.1).
4. Wire mobile filters to the same providers (4).
5. Housekeeping (6).

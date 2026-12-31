# Task provider: design notes

**Date:** 2026-11-22
**Files:** `lib/providers/task_provider.dart`, `lib/models/personal_task.dart`

This explains how `taskProvider` / `TaskNotifier` is built and why, so new methods follow the same pattern.

## Why `AsyncNotifier`

Tasks will eventually come from the .NET backend over HTTP, so loading is asynchronous and can fail. `AsyncNotifier` gives the UI an `AsyncValue` with `data` / `loading` / `error` states. The mobile and desktop screens already handle these with `ref.watch(taskProvider)`. So when the hard-coded test data is replaced by an API call, the screens don't need to change.

## The rule: `state` is the only source of truth

Riverpod rebuilds widgets **only when `state` is assigned a new value**. In the first version of the notifier:

```dart
var list = <PersonalTask>[];

FutureOr<List<PersonalTask>> toggleCompleted(int index) {
  list[index].completed = true;
  return list;
}
```

that rule was broken in three ways:

1. **The returned value is ignored.** Riverpod doesn't look at what a method returns, so the UI never redrew.
2. **The data was edited in place.** Even `state = AsyncData(list)` can be skipped, because it's the same list object that was already in `state`, so Riverpod has nothing new to see.
3. **`list` was a second copy of the data** next to `state`. The two could drift apart, and the field kept its contents if `build()` ran again, which would create duplicate tasks.

What every method in the notifier does now:

```dart
final tasks = state.value;      // read the current list
if (tasks == null) return;      // still loading or errored: nothing to change
state = AsyncData([...]);       // assign a NEW list
```

## Immutable model + `copyWith`

`PersonalTask` now has `final` fields and a `copyWith` method. You can no longer change a task that is already in the list (`task.completed = true` won't compile). Instead, you make a changed copy:

```dart
t.copyWith(completed: !t.completed, lastUpdated: DateTime.now())
```

This makes mistake 2 above impossible.

The constructor also uses **named parameters**. The old version took seven positional arguments, and three of them were `DateTime?` (`created`, `deadline`, `lastUpdated`). Swapping two of those would compile without any warning.

> Limitation: `copyWith` can't set a nullable field *back to* `null` (for example, clearing a deadline), because `null` means "keep the current value". If you need that, add a separate method such as `clearDeadline()`, or use a package like `freezed`.

## Identify tasks by `id`, not list position

`toggleCompleted` and `updateTask` find tasks by `id`. A position in the list stops pointing at the right task once the list is sorted, filtered (the planned All/Today/Upcoming filter) or reloaded from the server. `id` doesn't change.

`toggleCompleted` also really toggles now. The old version always set `true`.

## Using it from widgets

```dart
// rebuild when tasks change
final tasksAsync = ref.watch(taskProvider);

// trigger a change (in callbacks, use read, not watch)
ref.read(taskProvider.notifier).toggleCompleted(task.id);
ref.read(taskProvider.notifier).updateTask(task.copyWith(description: 'New text'));
```

## Next step: the backend

Don't put HTTP code in the notifier. Add a repository instead:

```dart
final taskRepositoryProvider = Provider((ref) => TaskRepository(/* http client, base url */));

class TaskRepository {
  Future<List<PersonalTask>> fetchTasks() async { ... }
  Future<PersonalTask> updateTask(PersonalTask task) async { ... }
}
```

Then:

- `build()` becomes `return ref.read(taskRepositoryProvider).fetchTasks();`
- Mutating methods become `async`. You can choose one of two orders:
  - **Server first:** call the API, then put the task the server returns into `state`. This is simpler and always correct, but the UI waits for the network.
  - **Optimistic:** update `state` right away, call the API, and put the previous list back if the call throws. The UI feels instant, but it takes a bit more code.
- `PersonalTask` will need `fromJson` / `toJson` to match the backend's Task model.
- New tasks: the editor currently creates them with `id: 0`. The real id should come from the backend's response. Add a `createTask` method that adds the returned task to `state`.

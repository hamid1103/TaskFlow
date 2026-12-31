// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$TaskResponseCWProxy {
  TaskResponse id(int id);

  TaskResponse completed(bool completed);

  TaskResponse created(DateTime created);

  TaskResponse deadline(DateTime deadline);

  TaskResponse lastUpdated(DateTime lastUpdated);

  TaskResponse description(String description);

  TaskResponse recurring(RecurringType recurring);

  TaskResponse tags(List<TaskTag> tags);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `TaskResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// TaskResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  TaskResponse call({
    int id,
    bool completed,
    DateTime created,
    DateTime deadline,
    DateTime lastUpdated,
    String description,
    RecurringType recurring,
    List<TaskTag> tags,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfTaskResponse.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfTaskResponse.copyWith.fieldName(...)`
class _$TaskResponseCWProxyImpl implements _$TaskResponseCWProxy {
  const _$TaskResponseCWProxyImpl(this._value);

  final TaskResponse _value;

  @override
  TaskResponse id(int id) => this(id: id);

  @override
  TaskResponse completed(bool completed) => this(completed: completed);

  @override
  TaskResponse created(DateTime created) => this(created: created);

  @override
  TaskResponse deadline(DateTime deadline) => this(deadline: deadline);

  @override
  TaskResponse lastUpdated(DateTime lastUpdated) =>
      this(lastUpdated: lastUpdated);

  @override
  TaskResponse description(String description) =>
      this(description: description);

  @override
  TaskResponse recurring(RecurringType recurring) => this(recurring: recurring);

  @override
  TaskResponse tags(List<TaskTag> tags) => this(tags: tags);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `TaskResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// TaskResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  TaskResponse call({
    Object? id = const $CopyWithPlaceholder(),
    Object? completed = const $CopyWithPlaceholder(),
    Object? created = const $CopyWithPlaceholder(),
    Object? deadline = const $CopyWithPlaceholder(),
    Object? lastUpdated = const $CopyWithPlaceholder(),
    Object? description = const $CopyWithPlaceholder(),
    Object? recurring = const $CopyWithPlaceholder(),
    Object? tags = const $CopyWithPlaceholder(),
  }) {
    return TaskResponse(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int,
      completed: completed == const $CopyWithPlaceholder()
          ? _value.completed
          // ignore: cast_nullable_to_non_nullable
          : completed as bool,
      created: created == const $CopyWithPlaceholder()
          ? _value.created
          // ignore: cast_nullable_to_non_nullable
          : created as DateTime,
      deadline: deadline == const $CopyWithPlaceholder()
          ? _value.deadline
          // ignore: cast_nullable_to_non_nullable
          : deadline as DateTime,
      lastUpdated: lastUpdated == const $CopyWithPlaceholder()
          ? _value.lastUpdated
          // ignore: cast_nullable_to_non_nullable
          : lastUpdated as DateTime,
      description: description == const $CopyWithPlaceholder()
          ? _value.description
          // ignore: cast_nullable_to_non_nullable
          : description as String,
      recurring: recurring == const $CopyWithPlaceholder()
          ? _value.recurring
          // ignore: cast_nullable_to_non_nullable
          : recurring as RecurringType,
      tags: tags == const $CopyWithPlaceholder()
          ? _value.tags
          // ignore: cast_nullable_to_non_nullable
          : tags as List<TaskTag>,
    );
  }
}

extension $TaskResponseCopyWith on TaskResponse {
  /// Returns a callable class that can be used as follows: `instanceOfTaskResponse.copyWith(...)` or like so:`instanceOfTaskResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$TaskResponseCWProxy get copyWith => _$TaskResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TaskResponse _$TaskResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('TaskResponse', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'id',
          'completed',
          'created',
          'deadline',
          'lastUpdated',
          'description',
          'recurring',
          'tags',
        ],
      );
      final val = TaskResponse(
        id: $checkedConvert('id', (v) => (v as num).toInt()),
        completed: $checkedConvert('completed', (v) => v as bool),
        created: $checkedConvert('created', (v) => DateTime.parse(v as String)),
        deadline: $checkedConvert(
          'deadline',
          (v) => DateTime.parse(v as String),
        ),
        lastUpdated: $checkedConvert(
          'lastUpdated',
          (v) => DateTime.parse(v as String),
        ),
        description: $checkedConvert('description', (v) => v as String),
        recurring: $checkedConvert(
          'recurring',
          (v) => $enumDecode(_$RecurringTypeEnumMap, v),
        ),
        tags: $checkedConvert(
          'tags',
          (v) => (v as List<dynamic>)
              .map((e) => $enumDecode(_$TaskTagEnumMap, e))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$TaskResponseToJson(TaskResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'completed': instance.completed,
      'created': instance.created.toIso8601String(),
      'deadline': instance.deadline.toIso8601String(),
      'lastUpdated': instance.lastUpdated.toIso8601String(),
      'description': instance.description,
      'recurring': _$RecurringTypeEnumMap[instance.recurring]!,
      'tags': instance.tags.map((e) => _$TaskTagEnumMap[e]!).toList(),
    };

const _$RecurringTypeEnumMap = {
  RecurringType.none: 'None',
  RecurringType.daily: 'Daily',
  RecurringType.weekly: 'Weekly',
  RecurringType.biWeekly: 'BiWeekly',
  RecurringType.monthly: 'Monthly',
};

const _$TaskTagEnumMap = {
  TaskTag.work: 'Work',
  TaskTag.personal: 'Personal',
  TaskTag.home: 'Home',
  TaskTag.errands: 'Errands',
  TaskTag.school: 'School',
};

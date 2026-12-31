// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_task_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$UpdateTaskRequestCWProxy {
  UpdateTaskRequest description(String? description);

  UpdateTaskRequest deadline(DateTime? deadline);

  UpdateTaskRequest recurring(RecurringType? recurring);

  UpdateTaskRequest tags(List<TaskTag>? tags);

  UpdateTaskRequest completed(bool? completed);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `UpdateTaskRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// UpdateTaskRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  UpdateTaskRequest call({
    String? description,
    DateTime? deadline,
    RecurringType? recurring,
    List<TaskTag>? tags,
    bool? completed,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfUpdateTaskRequest.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfUpdateTaskRequest.copyWith.fieldName(...)`
class _$UpdateTaskRequestCWProxyImpl implements _$UpdateTaskRequestCWProxy {
  const _$UpdateTaskRequestCWProxyImpl(this._value);

  final UpdateTaskRequest _value;

  @override
  UpdateTaskRequest description(String? description) =>
      this(description: description);

  @override
  UpdateTaskRequest deadline(DateTime? deadline) => this(deadline: deadline);

  @override
  UpdateTaskRequest recurring(RecurringType? recurring) =>
      this(recurring: recurring);

  @override
  UpdateTaskRequest tags(List<TaskTag>? tags) => this(tags: tags);

  @override
  UpdateTaskRequest completed(bool? completed) => this(completed: completed);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `UpdateTaskRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// UpdateTaskRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  UpdateTaskRequest call({
    Object? description = const $CopyWithPlaceholder(),
    Object? deadline = const $CopyWithPlaceholder(),
    Object? recurring = const $CopyWithPlaceholder(),
    Object? tags = const $CopyWithPlaceholder(),
    Object? completed = const $CopyWithPlaceholder(),
  }) {
    return UpdateTaskRequest(
      description: description == const $CopyWithPlaceholder()
          ? _value.description
          // ignore: cast_nullable_to_non_nullable
          : description as String?,
      deadline: deadline == const $CopyWithPlaceholder()
          ? _value.deadline
          // ignore: cast_nullable_to_non_nullable
          : deadline as DateTime?,
      recurring: recurring == const $CopyWithPlaceholder()
          ? _value.recurring
          // ignore: cast_nullable_to_non_nullable
          : recurring as RecurringType?,
      tags: tags == const $CopyWithPlaceholder()
          ? _value.tags
          // ignore: cast_nullable_to_non_nullable
          : tags as List<TaskTag>?,
      completed: completed == const $CopyWithPlaceholder()
          ? _value.completed
          // ignore: cast_nullable_to_non_nullable
          : completed as bool?,
    );
  }
}

extension $UpdateTaskRequestCopyWith on UpdateTaskRequest {
  /// Returns a callable class that can be used as follows: `instanceOfUpdateTaskRequest.copyWith(...)` or like so:`instanceOfUpdateTaskRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$UpdateTaskRequestCWProxy get copyWith =>
      _$UpdateTaskRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateTaskRequest _$UpdateTaskRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('UpdateTaskRequest', json, ($checkedConvert) {
      final val = UpdateTaskRequest(
        description: $checkedConvert('description', (v) => v as String?),
        deadline: $checkedConvert(
          'deadline',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        recurring: $checkedConvert(
          'recurring',
          (v) => $enumDecodeNullable(_$RecurringTypeEnumMap, v),
        ),
        tags: $checkedConvert(
          'tags',
          (v) => (v as List<dynamic>?)
              ?.map((e) => $enumDecode(_$TaskTagEnumMap, e))
              .toList(),
        ),
        completed: $checkedConvert('completed', (v) => v as bool?),
      );
      return val;
    });

Map<String, dynamic> _$UpdateTaskRequestToJson(UpdateTaskRequest instance) =>
    <String, dynamic>{
      'description': ?instance.description,
      'deadline': ?instance.deadline?.toIso8601String(),
      'recurring': ?_$RecurringTypeEnumMap[instance.recurring],
      'tags': ?instance.tags?.map((e) => _$TaskTagEnumMap[e]!).toList(),
      'completed': ?instance.completed,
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

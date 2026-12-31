// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_task_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$CreateTaskRequestCWProxy {
  CreateTaskRequest description(String? description);

  CreateTaskRequest deadline(DateTime? deadline);

  CreateTaskRequest recurring(RecurringType? recurring);

  CreateTaskRequest tags(List<TaskTag>? tags);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `CreateTaskRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// CreateTaskRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  CreateTaskRequest call({
    String? description,
    DateTime? deadline,
    RecurringType? recurring,
    List<TaskTag>? tags,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfCreateTaskRequest.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfCreateTaskRequest.copyWith.fieldName(...)`
class _$CreateTaskRequestCWProxyImpl implements _$CreateTaskRequestCWProxy {
  const _$CreateTaskRequestCWProxyImpl(this._value);

  final CreateTaskRequest _value;

  @override
  CreateTaskRequest description(String? description) =>
      this(description: description);

  @override
  CreateTaskRequest deadline(DateTime? deadline) => this(deadline: deadline);

  @override
  CreateTaskRequest recurring(RecurringType? recurring) =>
      this(recurring: recurring);

  @override
  CreateTaskRequest tags(List<TaskTag>? tags) => this(tags: tags);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `CreateTaskRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// CreateTaskRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  CreateTaskRequest call({
    Object? description = const $CopyWithPlaceholder(),
    Object? deadline = const $CopyWithPlaceholder(),
    Object? recurring = const $CopyWithPlaceholder(),
    Object? tags = const $CopyWithPlaceholder(),
  }) {
    return CreateTaskRequest(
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
    );
  }
}

extension $CreateTaskRequestCopyWith on CreateTaskRequest {
  /// Returns a callable class that can be used as follows: `instanceOfCreateTaskRequest.copyWith(...)` or like so:`instanceOfCreateTaskRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$CreateTaskRequestCWProxy get copyWith =>
      _$CreateTaskRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateTaskRequest _$CreateTaskRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('CreateTaskRequest', json, ($checkedConvert) {
      final val = CreateTaskRequest(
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
      );
      return val;
    });

Map<String, dynamic> _$CreateTaskRequestToJson(CreateTaskRequest instance) =>
    <String, dynamic>{
      'description': ?instance.description,
      'deadline': ?instance.deadline?.toIso8601String(),
      'recurring': ?_$RecurringTypeEnumMap[instance.recurring],
      'tags': ?instance.tags?.map((e) => _$TaskTagEnumMap[e]!).toList(),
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

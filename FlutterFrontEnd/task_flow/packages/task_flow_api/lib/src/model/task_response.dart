//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:task_flow_api/src/model/recurring_type.dart';
import 'package:task_flow_api/src/model/task_tag.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'task_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class TaskResponse {
  /// Returns a new [TaskResponse] instance.
  TaskResponse({

    required  this.id,

    required  this.completed,

    required  this.created,

    required  this.deadline,

    required  this.lastUpdated,

    required  this.description,

    required  this.recurring,

    required  this.tags,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final int id;



  @JsonKey(
    
    name: r'completed',
    required: true,
    includeIfNull: false,
  )


  final bool completed;



  @JsonKey(
    
    name: r'created',
    required: true,
    includeIfNull: false,
  )


  final DateTime created;



  @JsonKey(
    
    name: r'deadline',
    required: true,
    includeIfNull: false,
  )


  final DateTime deadline;



  @JsonKey(
    
    name: r'lastUpdated',
    required: true,
    includeIfNull: false,
  )


  final DateTime lastUpdated;



  @JsonKey(
    
    name: r'description',
    required: true,
    includeIfNull: false,
  )


  final String description;



  @JsonKey(
    
    name: r'recurring',
    required: true,
    includeIfNull: false,
  )


  final RecurringType recurring;



  @JsonKey(
    
    name: r'tags',
    required: true,
    includeIfNull: false,
  )


  final List<TaskTag> tags;





    @override
    bool operator ==(Object other) => identical(this, other) || other is TaskResponse &&
      other.id == id &&
      other.completed == completed &&
      other.created == created &&
      other.deadline == deadline &&
      other.lastUpdated == lastUpdated &&
      other.description == description &&
      other.recurring == recurring &&
      other.tags == tags;

    @override
    int get hashCode =>
        id.hashCode +
        completed.hashCode +
        created.hashCode +
        deadline.hashCode +
        lastUpdated.hashCode +
        description.hashCode +
        recurring.hashCode +
        tags.hashCode;

  factory TaskResponse.fromJson(Map<String, dynamic> json) => _$TaskResponseFromJson(json);

  Map<String, dynamic> toJson() => _$TaskResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:task_flow_api/src/model/recurring_type.dart';
import 'package:task_flow_api/src/model/task_tag.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'update_task_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class UpdateTaskRequest {
  /// Returns a new [UpdateTaskRequest] instance.
  UpdateTaskRequest({

     this.description,

     this.deadline,

     this.recurring,

     this.tags,

     this.completed,
  });

  @JsonKey(
    
    name: r'description',
    required: false,
    includeIfNull: false,
  )


  final String? description;



  @JsonKey(
    
    name: r'deadline',
    required: false,
    includeIfNull: false,
  )


  final DateTime? deadline;



  @JsonKey(
    
    name: r'recurring',
    required: false,
    includeIfNull: false,
  )


  final RecurringType? recurring;



  @JsonKey(
    
    name: r'tags',
    required: false,
    includeIfNull: false,
  )


  final List<TaskTag>? tags;



  @JsonKey(
    
    name: r'completed',
    required: false,
    includeIfNull: false,
  )


  final bool? completed;





    @override
    bool operator ==(Object other) => identical(this, other) || other is UpdateTaskRequest &&
      other.description == description &&
      other.deadline == deadline &&
      other.recurring == recurring &&
      other.tags == tags &&
      other.completed == completed;

    @override
    int get hashCode =>
        description.hashCode +
        deadline.hashCode +
        recurring.hashCode +
        tags.hashCode +
        completed.hashCode;

  factory UpdateTaskRequest.fromJson(Map<String, dynamic> json) => _$UpdateTaskRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateTaskRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


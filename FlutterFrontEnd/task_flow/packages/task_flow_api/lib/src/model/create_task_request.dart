//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:task_flow_api/src/model/recurring_type.dart';
import 'package:task_flow_api/src/model/task_tag.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'create_task_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CreateTaskRequest {
  /// Returns a new [CreateTaskRequest] instance.
  CreateTaskRequest({

     this.description,

     this.deadline,

     this.recurring,

     this.tags,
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





    @override
    bool operator ==(Object other) => identical(this, other) || other is CreateTaskRequest &&
      other.description == description &&
      other.deadline == deadline &&
      other.recurring == recurring &&
      other.tags == tags;

    @override
    int get hashCode =>
        description.hashCode +
        deadline.hashCode +
        recurring.hashCode +
        tags.hashCode;

  factory CreateTaskRequest.fromJson(Map<String, dynamic> json) => _$CreateTaskRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateTaskRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


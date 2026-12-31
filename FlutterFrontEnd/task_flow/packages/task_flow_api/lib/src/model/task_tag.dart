//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

enum TaskTag {
  @JsonValue(r'Work')
  work(r'Work'),
  @JsonValue(r'Personal')
  personal(r'Personal'),
  @JsonValue(r'Home')
  home(r'Home'),
  @JsonValue(r'Errands')
  errands(r'Errands'),
  @JsonValue(r'School')
  school(r'School');

  const TaskTag(this.value);

  final String value;

  @override
  String toString() => value;
}

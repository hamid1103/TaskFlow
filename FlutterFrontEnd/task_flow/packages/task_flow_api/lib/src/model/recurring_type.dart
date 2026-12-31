//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

enum RecurringType {
  @JsonValue(r'None')
  none(r'None'),
  @JsonValue(r'Daily')
  daily(r'Daily'),
  @JsonValue(r'Weekly')
  weekly(r'Weekly'),
  @JsonValue(r'BiWeekly')
  biWeekly(r'BiWeekly'),
  @JsonValue(r'Monthly')
  monthly(r'Monthly');

  const RecurringType(this.value);

  final String value;

  @override
  String toString() => value;
}

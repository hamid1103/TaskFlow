//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'login_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class LoginRequest {
  /// Returns a new [LoginRequest] instance.
  LoginRequest({

     this.username,

     this.password,

     this.rememberMe,

     this.descriptor,
  });

  @JsonKey(
    
    name: r'username',
    required: false,
    includeIfNull: false,
  )


  final String? username;



  @JsonKey(
    
    name: r'password',
    required: false,
    includeIfNull: false,
  )


  final String? password;



  @JsonKey(
    
    name: r'rememberMe',
    required: false,
    includeIfNull: false,
  )


  final bool? rememberMe;



  @JsonKey(
    
    name: r'descriptor',
    required: false,
    includeIfNull: false,
  )


  final String? descriptor;





    @override
    bool operator ==(Object other) => identical(this, other) || other is LoginRequest &&
      other.username == username &&
      other.password == password &&
      other.rememberMe == rememberMe &&
      other.descriptor == descriptor;

    @override
    int get hashCode =>
        username.hashCode +
        password.hashCode +
        rememberMe.hashCode +
        (descriptor == null ? 0 : descriptor.hashCode);

  factory LoginRequest.fromJson(Map<String, dynamic> json) => _$LoginRequestFromJson(json);

  Map<String, dynamic> toJson() => _$LoginRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


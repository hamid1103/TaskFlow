// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$LoginRequestCWProxy {
  LoginRequest username(String? username);

  LoginRequest password(String? password);

  LoginRequest rememberMe(bool? rememberMe);

  LoginRequest descriptor(String? descriptor);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `LoginRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// LoginRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  LoginRequest call({
    String? username,
    String? password,
    bool? rememberMe,
    String? descriptor,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfLoginRequest.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfLoginRequest.copyWith.fieldName(...)`
class _$LoginRequestCWProxyImpl implements _$LoginRequestCWProxy {
  const _$LoginRequestCWProxyImpl(this._value);

  final LoginRequest _value;

  @override
  LoginRequest username(String? username) => this(username: username);

  @override
  LoginRequest password(String? password) => this(password: password);

  @override
  LoginRequest rememberMe(bool? rememberMe) => this(rememberMe: rememberMe);

  @override
  LoginRequest descriptor(String? descriptor) => this(descriptor: descriptor);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `LoginRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// LoginRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  LoginRequest call({
    Object? username = const $CopyWithPlaceholder(),
    Object? password = const $CopyWithPlaceholder(),
    Object? rememberMe = const $CopyWithPlaceholder(),
    Object? descriptor = const $CopyWithPlaceholder(),
  }) {
    return LoginRequest(
      username: username == const $CopyWithPlaceholder()
          ? _value.username
          // ignore: cast_nullable_to_non_nullable
          : username as String?,
      password: password == const $CopyWithPlaceholder()
          ? _value.password
          // ignore: cast_nullable_to_non_nullable
          : password as String?,
      rememberMe: rememberMe == const $CopyWithPlaceholder()
          ? _value.rememberMe
          // ignore: cast_nullable_to_non_nullable
          : rememberMe as bool?,
      descriptor: descriptor == const $CopyWithPlaceholder()
          ? _value.descriptor
          // ignore: cast_nullable_to_non_nullable
          : descriptor as String?,
    );
  }
}

extension $LoginRequestCopyWith on LoginRequest {
  /// Returns a callable class that can be used as follows: `instanceOfLoginRequest.copyWith(...)` or like so:`instanceOfLoginRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$LoginRequestCWProxy get copyWith => _$LoginRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginRequest _$LoginRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('LoginRequest', json, ($checkedConvert) {
      final val = LoginRequest(
        username: $checkedConvert('username', (v) => v as String?),
        password: $checkedConvert('password', (v) => v as String?),
        rememberMe: $checkedConvert('rememberMe', (v) => v as bool?),
        descriptor: $checkedConvert('descriptor', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$LoginRequestToJson(LoginRequest instance) =>
    <String, dynamic>{
      'username': ?instance.username,
      'password': ?instance.password,
      'rememberMe': ?instance.rememberMe,
      'descriptor': ?instance.descriptor,
    };

import 'package:test/test.dart';
import 'package:task_flow_api/task_flow_api.dart';


/// tests for AuthApi
void main() {
  final instance = TaskFlowApi().getAuthApi();

  group(AuthApi, () {
    //Future<TokenResponse> apiAuthLoginPost(LoginRequest loginRequest) async
    test('test apiAuthLoginPost', () async {
      // TODO
    });

    //Future apiAuthProtectedGet() async
    test('test apiAuthProtectedGet', () async {
      // TODO
    });

    //Future<TokenResponse> apiAuthRefreshPost(RefreshTokenRequest refreshTokenRequest) async
    test('test apiAuthRefreshPost', () async {
      // TODO
    });

    //Future apiAuthRegisterPost(RegisterRequest registerRequest) async
    test('test apiAuthRegisterPost', () async {
      // TODO
    });

    //Future apiAuthRevokePost(RefreshTokenRequest refreshTokenRequest) async
    test('test apiAuthRevokePost', () async {
      // TODO
    });

  });
}

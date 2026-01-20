import 'auth_api.dart';

class AuthRepository {
  final AuthApi _api = AuthApi();

  Future<String> login(String identifier, String password) {
    return _api.login(identifier: identifier, password: password);
  }
}

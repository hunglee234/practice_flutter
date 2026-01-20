import '../../core/network/api_client.dart';
import '../../core/network/api_endpoints.dart';

class AuthApi {
  Future<String> login({
    required String identifier,
    required String password,
  }) async {
    final response = await ApiClient.dio.post(
      ApiEndpoints.login,
      data: {'identifier': identifier, 'password': password},
    );

    if (response.statusCode == 200) {
      return response.data['token'];
    }

    throw Exception('Login failed');
  }
}

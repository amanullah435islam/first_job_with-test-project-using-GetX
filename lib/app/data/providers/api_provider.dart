import 'package:get/get.dart';
import 'package:getx_advanced_app/app/core/constants.dart';

class ApiProvider extends GetConnect {
  ApiProvider() {
    httpClient.baseUrl = Constants.baseUrl;
    httpClient.timeout = Duration(seconds: 15);
  }

  // Example: POST /auth/login
  Future<Response> login(Map data) => post('auth/login', data);

  Future<Response> register(Map data) => post('auth/register', data);

  Future<Response> getProfile(String token) {
    final headers = {'Authorization': 'Bearer $token'};
    return get('user/profile', headers: headers);
  }

  // Add other endpoints here...
}

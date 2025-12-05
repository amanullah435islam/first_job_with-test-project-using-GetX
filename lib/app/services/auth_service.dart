import 'dart:async';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:getx_advanced_app/app/data/models/user_model.dart%20user_model.dart';

import '../data/providers/api_provider.dart';
import '../core/constants.dart';

class AuthService extends GetxService {
  final _box = GetStorage(Constants.storageBox);
  final ApiProvider _api = Get.find<ApiProvider>();

  Future<AuthService> init() async {
    // any init work
    return this;
  }

  String? get token => _box.read(Constants.tokenKey);

  bool get isLoggedIn => token != null;

  void saveToken(String token) {
    _box.write(Constants.tokenKey, token);
  }

  void clearToken() {
    _box.remove(Constants.tokenKey);
  }

  Future<UserModel> login(String email, String password) async {
    // If real backend available:
    // final res = await _api.login({'email': email, 'password': password});
    // if (res.status.hasError) throw res.statusText ?? 'Login failed';
    // return UserModel.fromJson(res.body);

    // Mocked response (useful for dev)
    await Future.delayed(Duration(seconds: 1));
    final mock = {
      'id': '1',
      'name': 'Amanullah',
      'email': email,
      'token': 'mock_token_123456',
    };
    saveToken(mock['token']!);
    return UserModel.fromJson(mock);
  }

  Future<UserModel> register(String name, String email, String password) async {
    // If real backend available:
    // final res = await _api.register({'name': name, 'email': email, 'password': password});
    // if (res.status.hasError) throw res.statusText ?? 'Registration failed';
    // return UserModel.fromJson(res.body);

    // Mocked register
    await Future.delayed(Duration(seconds: 1));
    final mock = {
      'id': '2',
      'name': name,
      'email': email,
      'token': 'mock_token_registered_98765',
    };
    saveToken(mock['token']!);
    return UserModel.fromJson(mock);
  }

  Future<void> logout() async {
    clearToken();
    await Future.delayed(Duration(milliseconds: 200));
  }
}

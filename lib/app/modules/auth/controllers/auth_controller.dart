import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../services/auth_service.dart';
import '../../../routes/app_routes.dart';
import '../../../core/theme.dart';

class AuthController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();

  final isLoading = false.obs;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();

  final loginFormKey = GlobalKey<FormState>();
  final registerFormKey = GlobalKey<FormState>();

  bool get isLoggedIn => _authService.isLoggedIn;

  var isDarkMode = false.obs;
  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
  }

  // Example login method
  Future<void> login() async {
    // Validate form first
    if (!loginFormKey.currentState!.validate()) return;

    try {
      isLoading.value = true;

      // Read user input from TextEditingControllers
      final email = emailController.text.trim();
      final password = passwordController.text.trim();

      // Call API service
      final user = await _authService.login(email, password);

      // On success → navigate
      Get.offAllNamed(AppRoutes.DASHBOARD);

      // Success message
      Get.snackbar(
        'Welcome',
        'Hello ${user.name}',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      // Error message
      Get.snackbar('Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  // Future<void> login() async {
  //   if (!loginFormKey.currentState!.validate()) return;
  //   try {
  //     isLoading.value = true;
  //     final user = await _authService.login(
  //       emailController.text.trim(),
  //       passwordController.text.trim(),
  //     );
  //     // navigate to dashboard
  //     Get.offAllNamed(AppRoutes.DASHBOARD);
  //     Get.snackbar(
  //       'Welcome',
  //       'Hello ${user.name}',
  //       snackPosition: SnackPosition.BOTTOM,
  //     );
  //   } catch (e) {
  //     Get.snackbar('Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }

  Future<void> register() async {
    if (!registerFormKey.currentState!.validate()) return;
    try {
      isLoading.value = true;
      final user = await _authService.register(
        nameController.text.trim(),
        emailController.text.trim(),
        passwordController.text.trim(),
      );
      Get.offAllNamed(AppRoutes.DASHBOARD);
      Get.snackbar(
        'Registered',
        'Welcome ${user.name}',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar('Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  void logout() async {
    await _authService.logout();
    Get.offAllNamed(AppRoutes.LOGIN);
  }

  // void toggleTheme() {
  //   ThemeService().switchTheme();
  // }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();
    super.onClose();
  }
}

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class AuthController extends GetxController {
//   // Example observable state
//   var isLoading = false.obs;

//     var isDarkMode = false.obs;

//   void toggleTheme() {
//     isDarkMode.value = !isDarkMode.value;
//     Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
//   }

//   // Example login method
//   Future<void> login(String email, String password) async {
//     isLoading.value = true;

//     await Future.delayed(const Duration(seconds: 2)); // simulate API call

//     print("Email: $email");
//     print("Password: $password");

//     isLoading.value = false;
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_advanced_app/app/widgets/custom_textfield.dart';
import 'package:getx_advanced_app/app/widgets/primary_button.dart';

import '../controllers/auth_controller.dart';
import '../../../routes/app_routes.dart';
import '../../../../utils/validators.dart';

class LoginView extends GetView<AuthController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: controller.loginFormKey,
          child: ListView(
            children: [
              SizedBox(height: 60),
              CustomTextField(
                controller: controller.emailController,
                labelText: 'Email',
                validator: emailValidator,
              ),
              SizedBox(height: 12),
              CustomTextField(
                controller: controller.passwordController,
                labelText: 'Password',
                obscureText: true,
                validator: passwordValidator,
              ),
              SizedBox(height: 20),
              Obx(
                () => PrimaryButton(
                  text: controller.isLoading.value ? 'Logging in...' : 'Login',
                  onPressed: controller.isLoading.value
                      ? null
                      : () => controller.login(),
                ),
              ),
              SizedBox(height: 12),
              TextButton(
                onPressed: () => Get.toNamed(AppRoutes.REGISTER),
                child: Text('Don\'t have an account? Register'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

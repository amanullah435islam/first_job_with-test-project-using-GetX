import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_advanced_app/app/widgets/custom_textfield.dart';
import 'package:getx_advanced_app/app/widgets/primary_button.dart';

import '../../../../../utils/validators.dart';

import '../controllers/auth_controller.dart';

class RegisterView extends GetView<AuthController> {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Register')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: controller.registerFormKey,
          child: ListView(
            children: [
              SizedBox(height: 20),
              CustomTextField(
                controller: controller.nameController,
                labelText: 'Name',
                validator: nameValidator,
              ),
              SizedBox(height: 12),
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
                  text: controller.isLoading.value
                      ? 'Registering...'
                      : 'Register',
                  onPressed: controller.isLoading.value
                      ? null
                      : controller.register,
                ),
              ),
              SizedBox(height: 12),
              TextButton(
                onPressed: () => Get.offNamed('/login'),
                child: Text('Already have an account? Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

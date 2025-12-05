import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_advanced_app/app/routes/app_routes.dart';
import '../../auth/controllers/auth_controller.dart';
import '../controllers/dashboard_controller.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final authCtrl = Get.find<AuthController>();
    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard'),
        actions: [
          IconButton(
            icon: Icon(Icons.brightness_6),
            onPressed: authCtrl.toggleTheme,
          ),
          IconButton(icon: Icon(Icons.logout), onPressed: controller.logout),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Obx(
              () => Text(
                'Name: ${controller.userName.value}',
                style: TextStyle(fontSize: 20),
              ),
            ),
            SizedBox(height: 12),
            Obx(
              () => Text(
                'Email: ${controller.userEmail.value}',
                style: TextStyle(fontSize: 16),
              ),
            ),
            SizedBox(height: 24),

            // ElevatedButton(
            //   onPressed: () {
            //     // Example navigation or action
            //     Get.snackbar('Action', 'This could open another feature.');
            //   },
            //   child: Text('Open Feature'),
            // ),
            ElevatedButton(
              onPressed: () {
                Get.toNamed(AppRoutes.FEATURE);
              },
              child: const Text("Go to Feature Page"),
            ),
          ],
        ),
      ),
    );
  }
}

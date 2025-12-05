import 'package:get/get.dart';
import '../controllers/auth_controller.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    /// Put your AuthController here
    /// Get.lazyPut ensures the controller is created only when needed
    Get.lazyPut<AuthController>(() => AuthController());
  }
}

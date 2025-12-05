import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../services/auth_service.dart';
import '../../../core/constants.dart';

class DashboardController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();
  final storage = GetStorage(Constants.storageBox);

  final userName = ''.obs;
  final userEmail = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // If you have user info stored, load it here. For demo, mock values:
    userName.value = 'Amanullah (Demo)';
    userEmail.value = 'aman@example.com';
  }

  void logout() {
    _authService.logout();
    Get.offAllNamed('/login');
  }
}

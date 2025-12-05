import 'package:get/get.dart';
import '../services/auth_service.dart';
import '../data/providers/api_provider.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // singletons
    Get.lazyPut<ApiProvider>(() => ApiProvider(), fenix: true);
    Get.lazyPut<AuthService>(() => AuthService(), fenix: true);
  }
}

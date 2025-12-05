import 'package:get/get.dart';
import 'package:getx_advanced_app/app/modules/dashboard/controllers/feature_controller.dart';


class FeatureBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FeatureController>(() => FeatureController());
  }
}

import 'package:get/get.dart';

import 'package:get/get.dart';

class FeatureController extends GetxController {
  // Example observable value
  var message = "Welcome to Feature Page".obs;

  void updateMessage(String newMsg) {
    message.value = newMsg;
  }
}

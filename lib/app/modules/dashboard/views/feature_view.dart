import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/feature_controller.dart';

class FeatureView extends GetView<FeatureController> {
  const FeatureView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Feature Page")),
      body: Center(
        child: Obx(
          () => Text(
            controller.message.value,
            style: const TextStyle(fontSize: 20),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          controller.updateMessage("Button clicked! Message updated.");
        },
        child: const Icon(Icons.refresh),
      ),
    );
  }
}

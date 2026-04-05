import 'package:get/get.dart';

import '../Admin/Add/Choose_add_controller.dart';

class Choose_addBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => Choose_addController());
  }
}
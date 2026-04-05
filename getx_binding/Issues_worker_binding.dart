import 'package:get/get.dart';

import '../Worker/Issues_worker/issues_worker_controller.dart';

class Issues_worker_Binding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => Issues_worker_Controller());
  }
}
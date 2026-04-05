import 'package:get/get.dart';

import '../Worker/home_worker/home_worker_screen_controller.dart';

class Home_worker_screen_Binding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => Home_worker_screenController());
  }
}
import 'package:get/get.dart';

import '../Worker/home_worker/home_worker_controller.dart';

class Home_worker_Binding implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => Home_worker_Controller());
  }
}
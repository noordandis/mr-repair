import 'package:get/get.dart';

import '../Worker/my_profile_worker/profile_controller.dart';

class Profile_workerBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => Profile_workerController());
  }
}
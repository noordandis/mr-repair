
import 'package:get/get.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

import '../User/my_profile_user/profile_controller.dart';

class Profile_userBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => Profile_userController());
  }
}

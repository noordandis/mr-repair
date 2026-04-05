
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

import '../User/home_user/Home_user_controller.dart';

import '../login/login_controller.dart';

class Home_UserBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => Home_UserController());
  }
}
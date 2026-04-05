
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

import '../User/home_user/Home_u_controller.dart';


class Home_UBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => Home_UController());
  }
}
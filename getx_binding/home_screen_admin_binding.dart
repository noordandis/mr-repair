
import 'package:get/get.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

import '../Admin/home_admin/home_admin_screen_controller.dart';


class Home_Admin_screenBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => Home_Admin_screenController());
  }
}
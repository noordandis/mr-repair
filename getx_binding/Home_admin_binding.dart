
import 'package:get/get.dart';

import '../Admin/home_admin/home_admin_controller.dart';



class Home_AdminBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => Home_AdminController());
  }
}
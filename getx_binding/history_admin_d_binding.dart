import 'package:get/get.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

import '../Admin/history_admin/history_admin_controller.dart';



class History_admin_d_Binding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => History_AdminController());
  }
}
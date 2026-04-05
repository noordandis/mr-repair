import 'package:get/get.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

import '../Admin/Add/add_admin_controller.dart';

class Add_AdminBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => Add_AdminController());
  }
}
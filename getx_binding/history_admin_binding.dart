import 'package:get/get.dart';

import '../Admin/history_admin/history_admin_controller.dart';

class History_admin_Binding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => History_AdminController());
  }
}
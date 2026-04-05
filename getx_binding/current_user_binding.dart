import 'package:get/get.dart';

import '../Admin/history_admin/history_admin_controller.dart';
import '../User/current_history/current_history_controller.dart';

class Current_user_Binding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => History_c_Controller());
  }
}
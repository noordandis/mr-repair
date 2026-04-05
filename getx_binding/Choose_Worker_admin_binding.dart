import 'package:get/get.dart';
import '../Admin/choose_worker/choose_worker_controller.dart';

class Choose_Worker_Admin_Binding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => Choose_Worker_AdminController());
  }
}
import 'package:get/get.dart';
import 'package:project_2/Admin/Issues_edit/issues_edit_controller.dart';

class Issues_edit_Binding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => Issues_edit_Controller());
  }
}
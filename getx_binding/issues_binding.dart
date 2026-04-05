import 'package:get/get.dart';
import 'package:project_2/Admin/Issues/issues_controller.dart';

class Issues_Binding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => Issues_Controller());
  }
}
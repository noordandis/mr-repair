import 'package:get/get.dart';
import 'package:project_2/Admin/Add/add_worker_controller.dart';

class Add_workerBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => Add_workerController());
  }
}
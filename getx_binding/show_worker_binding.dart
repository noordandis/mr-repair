
import 'package:get/get.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

import '../Admin/show_worker/show_worker_controller.dart';

class Show_worker_Binding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => Show_workerController());
  }
}

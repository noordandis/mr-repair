import 'package:get/get.dart';

import '../Admin/Worker_information_details/Worker_information_details_controller.dart';

class Worker_information_details_Binding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => Worker_information_details_Controller());
  }
}
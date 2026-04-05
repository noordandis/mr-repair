
import 'package:get/get.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

import '../Admin/request_details/request_details_controller.dart';

class Request_details_Binding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => Request_detailsController());
  }
}

import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../User/Order_details/order_details_controller.dart';

class Order_detailsBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => Order_detailsController());
  }
}
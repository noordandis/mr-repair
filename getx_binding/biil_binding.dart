
import 'package:get/get.dart';

import '../Worker/bill/bill_controller.dart';

class Bill_Binding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BillController());
  }
}
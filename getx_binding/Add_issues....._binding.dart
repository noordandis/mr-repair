import 'package:get/get.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

import '../Admin/Add/add_issues with price_controller.dart';

class Add_issues_priceBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => Add_issueewithprice_Controller());
  }
}
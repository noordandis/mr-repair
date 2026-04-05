import 'package:get/get.dart';

import '../Admin/show_issues/show_issue_controller.dart';

class Show_Issues_Binding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => Show_Issues_Controller());
  }
}
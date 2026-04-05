import 'package:get/get.dart';

import '../User/History_user/history_controller.dart';

class History_userBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HistoryController());
  }
}
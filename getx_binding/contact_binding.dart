import 'package:get/get.dart';

import '../User/Contact/contact_controller.dart';



class ContactBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ContactController());
  }
}
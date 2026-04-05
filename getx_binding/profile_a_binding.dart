import 'package:get/get.dart';

import '../Admin/my_profile_admin/profile_controller.dart';

class Profile_adminbinding implements Bindings {
@override
void dependencies() {
  Get.lazyPut(() => Profile_adminController());
}
}

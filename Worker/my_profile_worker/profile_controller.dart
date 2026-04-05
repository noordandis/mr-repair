import 'dart:convert';

import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:http/http.dart' as http;
import 'package:project_2/Worker/home_worker/home_worker.dart';
class Profile_workerController extends GetxController{
  bool showProgress = false;
  var valueChoose2;
  List Status=[
    " available","busy","unavailable"
  ];
  Future<void> profile_worker(phone, address) async {
    showProgress = true;
    update();
    final url = Uri.parse('https://example.com/api/register');
    final response = await http.post(
      url,
      body: json.encode({

        'phone': phone,
        'address': address,

      }),
      headers: {'Content-Type': 'application/json'},
    );
    if (response.statusCode == 401) {
      print("invalid_credentials");
    }
    if (response.statusCode == 500) {
      print("could_not_create_token");
    }
    if (response.statusCode == 200) {
      print('Registration successful!');
    }
    showProgress = false;
    Get.off(() => Home_Worker());
  }

}

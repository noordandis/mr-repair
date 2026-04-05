import 'dart:convert';

import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:http/http.dart' as http;
import 'package:project_2/Admin/home_admin/home_admin.dart';

import 'is_selected.dart';
class Show_workerController extends GetxController {
  bool showProgress = false;


  List<selected> selectedWorker =[];
  List<selected> worker = [
  ];
  Future<void> sendWorkers() async {
    bool showProgress = true;
    final url = Uri.parse('https://example.com/workers');
    final headers = {'Content-Type': 'application/json'};
    final encodedData = json.encode(worker);

      final response = await http.post(url, headers: headers, body: encodedData);
      print(response.body);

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
    Get.off(() => Home_Admin());
  }
}
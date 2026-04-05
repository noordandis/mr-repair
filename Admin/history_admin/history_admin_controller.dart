import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
class History_AdminController extends GetxController{
  bool showProgress = false;

  Future<void> history_admin() async {
    final url = Uri.parse('https://example.com/api/data');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final serviceName = data['serviceName'];
      final fname = data['fname'];
      final lname = data['lname'];
      final phone = data['phone'];
      final address = data['address'];
      final description = data['description'];
      final bill = data['bill'];
      final rate = data['rate'];
      final worker_name_1 = data['worker_name_1'];
      final worker_name_2 = data['worker_name_2'];
      final worker_name_3 = data['worker_name_3'];

      // Do something with the received data
    }  if (response.statusCode == 401) {
      print("invalid_credentials");
    }
    if (response.statusCode == 500) {
      print("could_not_create_token");
    }
    showProgress = false;

  }
}

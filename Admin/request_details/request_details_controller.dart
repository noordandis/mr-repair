import 'dart:convert';

import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:http/http.dart' as http;
class Request_detailsController extends GetxController{
  bool showProgress = false;

  Future<void> request_details() async {
    final url = Uri.parse('https://example.com/api/data');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final serviceName = data['serviceName'];
      final name = data['name'];//fname lname
      final phone = data['phone'];
      final address = data['address'];
      final description = data['description'];
      final imageFile = data['imageFile'];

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
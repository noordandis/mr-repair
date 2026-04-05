import 'dart:convert';

import 'package:get/get.dart';

import 'package:http/http.dart' as http;
class Home_Admin_screenController extends GetxController{
  bool showProgress = false;

  Future<void> request() async {
    final url = Uri.parse('https://example.com/api/data');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final serviceName = data['serviceName'];
      final name = data['name'];//fname lname
      final phone = data['phone'];

    }  if (response.statusCode == 401) {
      print("invalid_credentials");
    }
    if (response.statusCode == 500) {
      print("could_not_create_token");
    }
    showProgress = false;

  }
}

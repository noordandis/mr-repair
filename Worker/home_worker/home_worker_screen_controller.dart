import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
class Home_worker_screenController extends GetxController{
  bool showProgress = false;

  Future<void> Home_worker() async {
    final url = Uri.parse('https://example.com/api/data');
    bool showProgress = true;

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      final address = data['address'];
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

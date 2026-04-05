import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:project_2/User/home_user/home_user.dart';
class HistoryController extends GetxController{

  bool showProgress = false;

  Future<void> history_user() async {
    final url = Uri.parse('https://example.com/api/data');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final serviceName = data['serviceName'];
      final Price = data['Price'];


      // Do something with the received data
    }  if (response.statusCode == 401) {
      print("invalid_credentials");
    }
    if (response.statusCode == 500) {
      print("could_not_create_token");
    }
    showProgress = false;

  }
  int _rating = 0;
  Future<void> submitRating() async {
    final url = Uri.parse('https://example.com/api/rating');
    bool showProgress = true;
    final response = await http.post(
      url,
      body: {
        'rating': _rating.toString(),
      },
    );

    if (response.statusCode == 200) {
      bool showProgress = false;
      Get.off(() => Home_User());
    }
  }
}
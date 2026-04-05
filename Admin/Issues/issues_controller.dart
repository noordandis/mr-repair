
import 'dart:convert';

import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:http/http.dart' as http;
class Issues_Controller extends GetxController{
  bool showProgress = false;


  Future<void> show_issues() async {
    final url = Uri.parse('https://example.com/api/data');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final name_issue = data['name_issue'];
      final price = data['price'];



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
    }
  }
}
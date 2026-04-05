
import 'dart:convert';

import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:http/http.dart' as http;

import '../../Admin/home_admin/home_admin.dart';
import '../bill/bill_screen.dart';
import 'isselected_issue.dart';
class Issues_worker_Controller extends GetxController{
  bool showProgress = false;


  List<selected_issue> selectedIssue =[];
  List<selected_issue> issue = [
  ];
  Future<void> sendIssue() async {
    bool showProgress = true;
    final url = Uri.parse('https://example.com/workers');
    final headers = {'Content-Type': 'application/json'};
    final encodedData = json.encode(issue);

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
   Get.off(() => Bill());
  }
}
//
//   Future<void> issues_display() async {
//     final url = Uri.parse('https://example.com/api/data');
//     final response = await http.get(url);
//
//     if (response.statusCode == 200) {
//       final data = json.decode(response.body);
//       final name_issue = data['name_issue'];
//       final price = data['price'];
//
//
//
//       if (response.statusCode == 401) {
//         print("invalid_credentials");
//       }
//       if (response.statusCode == 500) {
//         print("could_not_create_token");
//       }
//       if (response.statusCode == 200) {
//         print('Registration successful!');
//       }
//       showProgress = false;
//     }
//   }
// }
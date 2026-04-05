import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:project_2/Admin/home_admin/home_admin.dart';
class Add_issueewithprice_Controller extends GetxController{
  var valueChoose;
  bool  showProgress = false;
  List Service_Name = [
  ' Furniture Maintenance',
    'Air Conditioning and Cooling',
    'Electrical Services',
    'Electronic Equipment',
    'Solar Energy',
    'Plumbing and Sanitary',
  ];

  Future<void> add_issue(sevice_name,issue_name,issue_price) async {
    showProgress = true;
    update();
    final url = Uri.parse('https://example.com/api/register');
    final response = await http.post(
      url,
      body: json.encode({
       'sevice_name':sevice_name,
        'issue_name':issue_name,
        'issue_price':issue_price,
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
    Get.off(() => Home_Admin());
  }


}
import 'dart:convert';

import 'package:get/get.dart';
import 'package:project_2/Admin/home_admin/home_admin.dart';
import 'package:http/http.dart' as http;
class Add_AdminController extends GetxController{
  bool passwordvisible = true;
  bool visible = false;
bool  showProgress = false;
  Future<void> add_admin(fname,lname,phone, address, email,password) async {
    showProgress = true;
    update();
    final url = Uri.parse('https://example.com/api/register');
    final response = await http.post(
      url,
      body: json.encode({
        'fname': fname,
        'lname': lname,
        'phone': phone,
        'address': address,
        'email': email,
        'password': password,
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

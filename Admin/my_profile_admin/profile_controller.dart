import 'dart:convert';
// import 'package:sqflite/sqflite.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:http/http.dart' as http;
import 'package:project_2/Admin/home_admin/home_admin.dart';
class Profile_adminController extends GetxController{
  bool showProgress = false;

  Future<void> p_profile_admin(phone, address, fname,lname,email) async {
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

  void sendCommandAndDelete() async {

    final url = Uri.parse('https://example.com/api/command');
    final payload = jsonEncode({'command': 'do_something'});
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: payload,
    );


    if (response.statusCode == 200) {
      // Future<void> deleteData(String fname,String lname, String email,
      //     String address,String phone,String password,String service_name) async {
      //
      //   var db = await openDatabase('my_db.db');
      //
      //
      //   await db.delete(
      //     'my_table',
      //     where: 'fname = ? AND lname = ?  AND service_name = ? AND password = ? '
      //         'AND phone = ? AND email = ? AND address = ?',
      //     whereArgs: [fname,lname, email,phone,password,service_name, address],
      //   );
      //
      //   // Close the database
      //   await db.close();
      // }
      print('Command sent successfully.');
    } else {
      print('Failed to send command: ${response.reasonPhrase}');
    }
  }


}


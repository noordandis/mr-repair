import 'dart:convert';
// import 'package:sqflite/sqflite.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:http/http.dart' as http;
import 'package:project_2/Admin/home_admin/home_admin.dart';
class Worker_information_details_Controller extends GetxController{
  bool passwordvisible = true;
  bool visible = false;
  var valueChoose;
  List Service_Name = [
    ' Furniture Maintenance',
    'Air Conditioning and Cooling',
    'Electrical Services',
    'Electronic Equipment',
    'Solar Energy',
    'Plumbing and Sanitary',
  ];
  bool showProgress = false;
  Future<void> worker_information() async {
    final url = Uri.parse('https://example.com/api/data');
    final response = await http.get(url);
    showProgress = true;
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final fname = data['fname'];
      final lname = data['lname'];
      final phone = data['phone'];
      final address = data['address'];
      final email = data['email'];
      final password = data['password'];
      final service_name = data['service_name'];
      showProgress = false;}
      if (response.statusCode == 500) {
        print("could_not_create_token");
      }
      if (response.statusCode == 200) {
        print('Registration successful!');
      }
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

import 'dart:convert';
// import 'package:sqflite/sqflite.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:http/http.dart' as http;
class Issues_edit_Controller extends GetxController{
  bool showProgress = false;

  Future<void> p_Issues_edit(name_issue,price) async {
    showProgress = true;
    update();
    final url = Uri.parse('https://example.com/api/register');
    final response = await http.post(
      url,
      body: json.encode({
        'name_issue': name_issue,
        'price': price,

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
      // Future<void> deleteData(String price,String name_issue,) async {
      //
      //   var db = await openDatabase('my_db.db');
      //
      //
      //   await db.delete(
      //     'my_table',
      //     where: 'name_issue = ? AND price = ? ',
      //     whereArgs: [name_issue,price],
      //   );
      //
      //   // Close the database
      //   await db.close();
      // }
      print('Command sent successfully.');
    } else {
      print('Failed to send command: ${response.reasonPhrase}');
    }
  }}
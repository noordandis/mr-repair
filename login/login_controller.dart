import 'dart:convert';
import 'dart:math';
import 'package:flutter_email_sender/flutter_email_sender.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
// import 'package:http/http.dart' as http;
import 'package:project_2/Admin/home_admin/home_admin.dart';
import 'package:project_2/User/home_user/home_user.dart';
import 'package:project_2/Worker/home_worker/home_worker_screen.dart';
import 'package:project_2/constants.dart' as constants;

import '../Rigester/verification_screen.dart';
import '../Worker/home_worker/home_worker.dart';
class LoginController extends GetxController{
  bool showProgress = false;
  bool passwordvisible = true;
  bool visible = false;

  Future<void> loginUser(email, password) async {
    //TODO: send email and password
    showProgress = true;
    update();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

      String? role = prefs.getString('role');

    var url = Uri.http(constants.mainURL, 'api/login');
    var response =
    await http.post(url, body: json.encode({'email': email, 'password': password}));
    print(response.body);
    String verificationCode = generateVerificationCode();
    sendVerificationEmail(email as String, verificationCode);
    Get.off(() => verification_Screen());

      if (role == 'admin') {
        var data = jsonDecode(response.body);
        // var login = Login.fromJson(data);
        Get.off(() => Home_Admin());
      }
      if (role == 'User') {
        var data = jsonDecode(response.body);
        // var login = Login.fromJson(data);
        Get.off(() => Home_User());
      }
      if (role == 'worker') {
        var data = jsonDecode(response.body);
        // var login = Login.fromJson(data);
        Get.off(() => Home_Worker());
      }
      print(response.statusCode);
      if (response.statusCode == 401) {
        print("invalid_credentials");
      }
      if (response.statusCode == 500) {
        print("could_not_create_token");
      }

    showProgress = false;

    update();
  }



//generate Verification Code
  String generateVerificationCode() {
    Random random = new Random();
    int randomNumber = random.nextInt(900000) + 10000;
    return randomNumber.toString();
  }
  // send the verification code to the user's email:
  Future<void> sendVerificationEmail(String email, String code) async {
    final Email emailMessage = Email(
      body: 'Hello ,\n\nYour verification code is: $code',
      subject: 'Verify your account',
      recipients: [email],
      isHTML: false,
    );

    try {
      await FlutterEmailSender.send(emailMessage);
    } catch (error) {
      print(error.toString());
    }
  }
}
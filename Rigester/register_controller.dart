
import 'dart:convert';
import 'dart:math';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_email_sender/flutter_email_sender.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:project_2/Rigester/verification_screen.dart';

class RegisterController extends GetxController{
   bool showProgress = false;
  bool passwordvisible = true;
   bool visible = false;

/////
  Future<void> Rigester_User (first_name,last_name,address,phone,email,password)async{
    showProgress = true;
    update();
    final url = Uri.parse('https://example.com/api/register');
    final response = await http.post(
      url,
      body: json.encode({
      'first_name':first_name,
        'last_name':last_name,
        'address':address,
        'phone':phone,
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
      String verificationCode = generateVerificationCode();
     sendVerificationEmail(email, verificationCode,first_name);
      Get.off(() => verification_Screen());
    }
    showProgress =false;

  }


//generate Verification Code
  String generateVerificationCode() {
    Random random = new Random();
    int randomNumber = random.nextInt(900000) + 10000;
    return randomNumber.toString();
  }
  // send the verification code to the user's email:
  Future<void> sendVerificationEmail(String email, String code, String name) async {
    final Email emailMessage = Email(
      body: 'Hello $name,\n\nYour verification code is: $code',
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
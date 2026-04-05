
import 'dart:convert';
import 'dart:io';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:project_2/User/home_user/home_user.dart';

import '../current_history/current_history_screen.dart';
class Order_detailsController extends GetxController {
  bool showProgress = false;
//service name
   File? _imageFile;

  final picker = ImagePicker();
  Future<void> Order_details(phone, address, description, image) async {
    showProgress = true;
    update();
    final url = Uri.parse('https://example.com/api/register');
    final bytes = await _imageFile!.readAsBytes();
    final base64Image = base64Encode(bytes);
    final response = await http.post(
      url,
      body: json.encode({
        'phone': phone,
        'address': address,
        'description': description,
        'image': base64Image,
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
    Get.off(() => History_c());
  }

}

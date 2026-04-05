import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class BillController extends GetxController{
  bool showProgress = false;
  Future<double> getBill() async {
    final url = Uri.parse('https://example.com/bill');
    bool showProgress = true;
    try {
      final response = await http.get(url);
      final responseData = json.decode(response.body);
      final bill = responseData['bill'];
      bool showProgress = false;
      return bill;
    } catch (error) {
      throw (error);
    }
  }
}

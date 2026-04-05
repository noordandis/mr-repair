import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../../constants.dart';
import 'current_history_controller.dart';


class History_c extends StatefulWidget {
  @override
  _History_c createState() => _History_c();
}

class _History_c extends State<History_c> {
  History_c_Controller controller = Get.put(History_c_Controller());
  var controller_ServicesName =TextEditingController();
  var controller_description =TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text(
          "Current Requests",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [firstbackcolor, secondbackcolor, thirdbackcolor],
          ),
        ),
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: 10,
              ),
              Container(
                margin: EdgeInsets.all(15),
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(5.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white54,
                    ),
                  ],
                ),
                child: Column(
                  children: [

                    SizedBox(
                      width: 20,
                    ),
                    Container(

                      child: Text(
                        '$controller_ServicesName',
                        style: TextStyle(color: Color(0xFF950774),
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),

                        Container(
                          child: Text(
                            '$controller_description',
                            style: TextStyle(color: Color(0xD2068017),
                                fontSize: 17, fontWeight: FontWeight.bold),
                          ),
                        ),


                    SizedBox(
                      height: 20,
                    ),

                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

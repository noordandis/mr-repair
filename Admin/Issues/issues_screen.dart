

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../constants.dart';
import '../Issues_edit/issues_edit_screen.dart';
import 'issues_controller.dart';

class Issues extends StatefulWidget{
  String service_name;

  Issues(this.service_name);
  @override
  State<StatefulWidget> createState() {
    return _Issues(this.service_name);
  }
}
class _Issues extends State<Issues>{
  String service_name;

  _Issues(this.service_name);

  Issues_Controller controller = Get.find();
  TextEditingController name_issueController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text(
          service_name,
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
          child: Column(
              children: [
Container(
  child: Column(
    children: [
      SizedBox(height: 20),
      Container(
        child:      Stack(
          children: [

            Container(

              color: Colors.white54,
              margin: EdgeInsets.all(10),
              height:100,
              width: MediaQuery.of(context).size.width,
              child: ElevatedButton(

                style: ElevatedButton.styleFrom(
                  primary: Color(0x0),
                  padding: EdgeInsets.symmetric(
                      horizontal: 35, vertical: 13),
                  //  textStyle: TextStyle(
                  //      fontSize: 30,
                  //      fontWeight: FontWeight.bold)),
                ),
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (BuildContext context) {
                        return Issues_edit();
                      }));
                },
                child: null,
              ),
            ),
            Container(
              margin: EdgeInsets.all(15),
              child: Column(
                children: [

                  Container(
                    margin: EdgeInsets.all(15),
                    child: Text('$name_issueController',style: TextStyle(
                        color: Colors.purple,fontSize: 15,fontWeight: FontWeight.bold
                    ),),
                  ),
                  Container(
                    margin: EdgeInsets.all(15),
                    child: Text('$priceController',style: TextStyle(
                        color: Colors.purple,fontSize: 15,fontWeight: FontWeight.bold
                    ),),
                  ),

                ],
              ),
            ),
          ],
        ),
      ),

    ],
  ),
)
          ]),
        ),

    );
  }
}
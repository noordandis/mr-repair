import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';

import '../../constants.dart';
import 'history_admin_controller.dart';
import 'history_admin_details.dart';

class History_Admin extends StatefulWidget{

  @override
  _History_Admin createState() => _History_Admin();

  }

class _History_Admin extends State<History_Admin> {
  History_AdminController controller = Get.find();
  var controller_ServicesName =TextEditingController();
  var controller_rate =TextEditingController();
  var controller_bill =TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text(
          "History ",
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
                    Stack(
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
                                    return History_Admin_d();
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
                                      child: Text('$controller_ServicesName',style: TextStyle(
                                          color: Colors.purple,fontSize: 15,fontWeight: FontWeight.bold
                                      ),),
                                    ),
                                    Container(
                                      margin: EdgeInsets.all(10),
                                      child: Text('$controller_rate',style: TextStyle(
                                          color: Colors.indigo,fontSize: 18,fontWeight: FontWeight.bold
                                      ),),
                                    ),
                                    Container(
                                      margin: EdgeInsets.only(left: 30,bottom: 20,top: 5),
                                      child: Text('$controller_bill',style: TextStyle(
                                          color: Colors.black,fontSize: 18,fontWeight: FontWeight.bold
                                      ),),
                                    ),
                                  ],
                                ),
                              ),
                        ],
                          ),

                      ],
                    ),

                ),

            ],
          ),

      ),
      )
    );
  }

}
import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants.dart';
import 'Worker_information_details_controller.dart';
import 'package:http/http.dart' as http;
class Worker_information_details extends StatefulWidget{
  @override
  _Worker_information_details createState() => _Worker_information_details();
}

class _Worker_information_details extends State<Worker_information_details> {
  Worker_information_details_Controller controller = Get.find();
  final formKey = GlobalKey<FormState>();

  var fnameController = TextEditingController();
  var lnameController = TextEditingController();
  var emailController = TextEditingController();
  var phoneController = TextEditingController();
  var addressController = TextEditingController();
  var passwordController = TextEditingController();
  var service_nameController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text(
          "Worker Information ",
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

              Container(

                color: Colors.white10,
                child: Text('$fnameController'
                  ,style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold),),
          margin: EdgeInsets.all(15),
          padding: EdgeInsets.only(
              left: 7, right: 7, top: 10, bottom: 10),
          height: 55,
          decoration: BoxDecoration(
              border:
              Border.all(color: Colors.black45),
              borderRadius:
              BorderRadius.circular(5.0)),),
              Container(

                color: Colors.white10,
                child: Text('$lnameController'
                  ,style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold),),
                margin: EdgeInsets.all(15),
                padding: EdgeInsets.only(
                    left: 7, right: 7, top: 10, bottom: 10),
                height: 55,
                decoration: BoxDecoration(
                    border:
                    Border.all(color: Colors.black45),
                    borderRadius:
                    BorderRadius.circular(5.0)),
                ),
              Container(

                color: Colors.white10,
                child: Text('$phoneController'
                  ,style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold),),
                  margin: EdgeInsets.all(15),
                  padding: EdgeInsets.only(
                      left: 7, right: 7, top: 10, bottom: 10),
                  height: 55,
                  decoration: BoxDecoration(
                      border:
                      Border.all(color: Colors.black45),
                      borderRadius:
                      BorderRadius.circular(5.0)),),
              Container(

                color: Colors.white10,
                child: Text('$addressController'
                  ,style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold),),
                margin: EdgeInsets.all(15),
                padding: EdgeInsets.only(
                    left: 7, right: 7, top: 10, bottom: 10),
                height: 55,
                decoration: BoxDecoration(
                    border:
                    Border.all(color: Colors.black45),
                    borderRadius:
                    BorderRadius.circular(5.0)),),
              Container(

                color: Colors.white10,
                child: Text('$service_nameController'
                  ,style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold),),
                margin: EdgeInsets.all(15),
                padding: EdgeInsets.only(
                    left: 7, right: 7, top: 10, bottom: 10),
                height: 55,
                decoration: BoxDecoration(
                    border:
                    Border.all(color: Colors.black45),
                    borderRadius:
                    BorderRadius.circular(5.0)),),
              Container(

                color: Colors.white10,
                child: Text('$emailController',style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold),),
                    margin: EdgeInsets.all(15),
                padding: EdgeInsets.only(
                    left: 7, right: 7, top: 10, bottom: 10),
                height: 55,
                decoration: BoxDecoration(
                    border:
                    Border.all(color: Colors.black45),
                    borderRadius:
                    BorderRadius.circular(5.0)),
                ),
              // Container(
              //   padding: EdgeInsets.all(5),
              //   margin: EdgeInsets.all(5),
              //   color: Colors.white10,
              //   child: Text('$passwordController'
              //
              //   ),),

              SizedBox(height: 15),




                    Container(
                      margin: EdgeInsets.only(top: 5,left: 80,right: 0),
                      child: IconButton(

                        style: ElevatedButton.styleFrom(
                          primary: Color(0xFFEADFE3),
                          padding: EdgeInsets.only(left: 10,top: 5,right: 10,bottom: 10),

                          //  textStyle: TextStyle(
                          //      fontSize: 30,
                          //      fontWeight: FontWeight.bold)),
                        ),
                        onPressed: () { controller.sendCommandAndDelete();  }, icon: Icon(Icons.delete,
                        size: 40,color: Color(0xFF626265),
                      ),
                        // child: Text('Delete',style: TextStyle(fontSize:15,fontWeight: FontWeight.bold,),),

                      ),
                    ),




            ],
          ),
        ),
      ),
    );
  }

}
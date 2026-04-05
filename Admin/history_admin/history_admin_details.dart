import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';

import '../../constants.dart';
import 'history_admin_controller.dart';

class History_Admin_d extends StatefulWidget{

  @override
  _History_Admin_d createState() => _History_Admin_d();

}

class _History_Admin_d extends State<History_Admin_d> {
  History_AdminController controller = Get.find();
  var controller_ServicesName =TextEditingController();
  var controller_fname =TextEditingController();
  var controller_lname =TextEditingController();
  var controller_Phone =TextEditingController();
  var controller_address =TextEditingController();
  var controller_description =TextEditingController();
  var controller_rate =TextEditingController();
  var controller_bill =TextEditingController();
  var controller_worker_1 =TextEditingController();
  var controller_worker_2 =TextEditingController();
  var controller_worker_3 =TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                child: Text(
                            '$controller_ServicesName',
                            style: TextStyle(color: Color(0xD21648C4),
                                fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                        ),
                        SizedBox(
                          width: 20,
                        ),
                        Container(
                          child: Text(
                            '$controller_fname  +  $controller_lname',
                            style: TextStyle(color: Color(0xFF950774),
                                fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                        ),

                    SizedBox(
                      height: 20,
                    ),
                        Container(
                          child: Text(
                            '$controller_address',
                            style: TextStyle(
                                fontSize: 17, fontWeight: FontWeight.bold),
                          ),
                        ),
                        SizedBox(
                          width: 20,
                        ),
                        Container(
                          child: Text(
                            '$controller_Phone',
                            style: TextStyle(color: Color(0xD2068017),
                                fontSize: 17, fontWeight: FontWeight.bold),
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
              Container(
                child: Text(
                  '$controller_bill',
                  style: TextStyle(color: Color(0xD2068017),
                      fontSize: 17, fontWeight: FontWeight.bold),
                ),
              ),

              SizedBox(
                height: 20,
              ),
              Container(
                child: Text(
                  '$controller_worker_1',
                  style: TextStyle(color: Color(0xD2068017),
                      fontSize: 17, fontWeight: FontWeight.bold),
                ),
              ),

              SizedBox(
                height: 20,
              ),
              Container(
                child: Text(
                  '$controller_worker_2',
                  style: TextStyle(color: Color(0xD2068017),
                      fontSize: 17, fontWeight: FontWeight.bold),
                ),
              ),

              SizedBox(
                height: 20,
              ),        Container(
                child: Text(
                  '$controller_worker_3',
                  style: TextStyle(color: Color(0xD2068017),
                      fontSize: 17, fontWeight: FontWeight.bold),
                ),
              ),

              SizedBox(
                height: 20,
              ),
              Container(
                child: Text(
                  '$controller_rate',
                  style: TextStyle(color: Color(0xD2068017),
                      fontSize: 17, fontWeight: FontWeight.bold),
                ),
              ),

              SizedBox(
                height: 20,
              ),
                        // Container(
                        //   child: Text('Rating :',style: TextStyle(color: Color(0xFF6B1E9C),fontWeight: FontWeight.bold,fontSize: 20),),
                        // ),
                        // SizedBox(width: 20,),
                        // Container(
                        //   child: RatingBar.builder(
                        //     initialRating: 0,
                        //     minRating: 0,
                        //     direction: Axis.horizontal,
                        //     allowHalfRating: true,
                        //     itemCount: 5,
                        //     itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
                        //     itemBuilder: (context, _) => Icon(
                        //       Icons.star,
                        //       color: Colors.amber,
                        //     ),
                        //     onRatingUpdate: (rating) {
                        //       print(rating);
                        //     },
                        //   ),
                        // ),


                  ],
                ),
              ),
      ),

    );
  }

}
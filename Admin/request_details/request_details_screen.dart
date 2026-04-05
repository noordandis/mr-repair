import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_2/Admin/choose_worker/choose_worker_screen.dart';
import 'package:project_2/Admin/request_details/request_details_controller.dart';
import 'package:project_2/Admin/show_worker/show_worker.dart';

import '../../constants.dart';

class Request_details extends StatefulWidget {
  @override
  _Request_details createState() => _Request_details();
}

class _Request_details extends State<Request_details> {
  Request_detailsController controller = Get.find();
 var controller_ServicesName =TextEditingController();
  var controller_Name =TextEditingController();
  var controller_Phone =TextEditingController();
  var controller_address =TextEditingController();
  var controller_description =TextEditingController();
  var controller_imageFile =TextEditingController();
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
        child: Column(
          children: [
            SizedBox(height: 20),
            Container(
              alignment: Alignment.topLeft,
              margin: EdgeInsets.all(5),
              padding: EdgeInsets.only(top: 20, bottom: 20, left: 20),
              child: Text(
               '$controller_ServicesName',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
              ),
            ),
            SizedBox(height: 10),
            Container(
                // child: Image,
                ),
            SizedBox(height: 10),
            Container(
              margin: EdgeInsets.all(5),
              alignment: Alignment.topLeft,
              padding: EdgeInsets.only(top: 20, bottom: 20, left: 20),
              child: Text(
                '$controller_Name',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
              ),
            ),
            SizedBox(height: 10),
            Container(
              margin: EdgeInsets.all(5),
              alignment: Alignment.topLeft,
              padding: EdgeInsets.only(top: 20, bottom: 20, left: 20),
              child: Text(
                '$controller_Phone',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
              ),
            ),
            SizedBox(height: 10),
            Container(
              margin: EdgeInsets.all(5),
              alignment: Alignment.topLeft,
              padding: EdgeInsets.only(top: 20, bottom: 20, left: 20),
              child: Text(
                '$controller_address',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              decoration: BoxDecoration(
                // color: Colors.white24,
                borderRadius: BorderRadius.circular(5),
              ),
            ),
            SizedBox(height: 10),
            Container(
              margin: EdgeInsets.all(5),
              alignment: Alignment.topLeft,
              padding: EdgeInsets.only(top: 20, bottom: 20, left: 20),
              child: Text(
                '$controller_description',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
              ),
            ),
            //image display
            Container(

            ),
            Container(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  primary: Color(0x0),
                  padding: EdgeInsets.symmetric(horizontal: 35, vertical: 13),
                  //  textStyle: TextStyle(
                  //      fontSize: 30,
                  //      fontWeight: FontWeight.bold)),
                ),
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (BuildContext context) {
                    return Choose_Worker_Admin();
                  }));
                },
                child: Text(
                  'Choose workers',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
/*
Container(
              margin: EdgeInsets.only(left: 10,right: 10),
              color: Colors.white10,
              padding: EdgeInsets.only(top: 10.0),
              child: TextField(
                decoration: InputDecoration(
                  enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        width: 2,
                        color: Colors.black,
                      ),
                      borderRadius: BorderRadius.circular(10.0)),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.black26),

                  ),
                  suffixIcon: Icon(
                    Icons.home_outlined,
                    color: Colors.white,
                  ),
                ),
                // onChanged: (value){
                //   controller.image=value;
                // },
              ),
            ),
 */

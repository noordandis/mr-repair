import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:project_2/User/my_profile_user/profile_controller.dart';
import 'package:project_2/Worker/my_profile_worker/profile_controller.dart';
import 'package:project_2/constants.dart';

import 'package:http/http.dart' as http;
class Profile_w extends StatefulWidget {
  @override
  _Profile_w createState() => _Profile_w();
}

class _Profile_w extends State<Profile_w> {
  Profile_workerController controller = Get.find();
  TextEditingController status_controller = TextEditingController();
  TextEditingController fnameController = TextEditingController();
  TextEditingController lnameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController addressController = TextEditingController();

  Future<void> profile_user() async {
    final url = Uri.parse('https://example.com/api/data');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final fname = data['fname'];
      final lname = data['lname'];
      final phone = data['phone'];
      final address = data['address'];
      final email = data['email'];

      setState(() {
        fnameController.text = fname;
        lnameController.text = lname;
        phoneController.text = phone;
        addressController.text = address;
        emailController.text = email;
      });


    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text(
          "My Profile",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body:
      Container(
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
          child:Column( children: [
            SizedBox(
              height: 25,
            ),
            Container(
              margin: EdgeInsets.all(15),
              padding: EdgeInsets.only(
                  left: 3, right: 5, top: 10, bottom: 10),
              height: 55,
              decoration: BoxDecoration(
                  border:
                  Border.all(color: Colors.black45),
                  borderRadius:
                  BorderRadius.circular(5.0)),

              child: DropdownButton(
                hint: Text(
                  " Status:",
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
                icon: Icon(
                  Icons.arrow_downward,
                  color: Colors.black,
                ),
                // isExpanded: true,
                underline: SizedBox(),
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,fontWeight: FontWeight.bold),
                value: controller.valueChoose2,

                onChanged: (newValue) {
                  controller.valueChoose2 =
                      newValue;
                  controller.update();

                  controller:status_controller;

                },
                items: controller.Status.map(
                      (valueItem7) {
                    return DropdownMenuItem(
                      value: valueItem7,
                      child: Text(valueItem7),
                    );
                  },
                ).toList(),
              ),

            ),
            Container(
              margin: EdgeInsets.only(left: 10,right: 10),
              padding: EdgeInsets.only(top: 10),
              color: Colors.white10,
              child: TextField(
                decoration: InputDecoration(
                  enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        width: 2,
                        color: Colors.black,
                      ),
                      borderRadius: BorderRadius.circular(10.0)),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.black),
                  ),    suffixIcon: Icon(
                  Icons.person,
                  color: Colors.white,
                ),
                ),
                controller:fnameController,
                // onChanged: (value) {
                //   fnameController.text = value;
                // },
                keyboardType: TextInputType.text,
                style: TextStyle(
                    color: Colors.black87, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(
              height: 25,
            ),
            Container(
              margin: EdgeInsets.only(left: 10,right: 10),
              padding: EdgeInsets.only(top: 10),
              color: Colors.white10,
              child: TextField(
                decoration: InputDecoration(
                  enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        width: 2,
                        color: Colors.black,
                      ),
                      borderRadius: BorderRadius.circular(10.0)),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.black),
                  ),
                  suffixIcon: Icon(
                    Icons.family_restroom,
                    color: Colors.white,
                  ),
                ),
                controller:lnameController,
                // onChanged: (value) {
                //  lnameController.text = value;
                // },
                keyboardType: TextInputType.text,
                style: TextStyle(
                    color: Colors.black87, fontWeight: FontWeight.bold),
              ),
            ),
            /////////////////////////////
            SizedBox(
              height: 25,
            ),
            Container(
              margin: EdgeInsets.only(left: 10,right: 10),
              padding: EdgeInsets.only(top: 10),
              color: Colors.white10,
              child: TextFormField(
                decoration: InputDecoration(
                  enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        width: 2,
                        color: Colors.black,
                      ),
                      borderRadius: BorderRadius.circular(10.0)),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.black),
                  ),
                  suffixIcon: Icon(
                    Icons.call,
                    color: Colors.white,
                  ),
                ),
                controller:phoneController,
                onChanged: (value) {
                  phoneController.text = value;
                },
                keyboardType: TextInputType.phone,
                style: TextStyle(
                    color: Colors.black87, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(
              height: 25,
            ),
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
                    Icons.email,
                    color: Colors.white,
                  ),
                ),
                controller:emailController,
                // onChanged: (value) {
                //   emailController.text = value;
                // },
                keyboardType: TextInputType.emailAddress,
                style: TextStyle(
                    color: Colors.black87, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(
              height: 25,
            ),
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
                controller:addressController,
                onChanged: (value) {
                  addressController.text = value;
                }, keyboardType: TextInputType.text,
                style: TextStyle(
                    color: Colors.black87, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(
              height: 45,
            ),

            Container(


              child: ElevatedButton(

                  style: ElevatedButton.styleFrom(
                     primary: Colors.purple,
                    padding: EdgeInsets.symmetric(horizontal: 55, vertical: 15),
                    //  textStyle: TextStyle(
                    //      fontSize: 30,
                    //      fontWeight: FontWeight.bold)),
                  ),
                onPressed: () {  controller.profile_worker(phoneController.text,
                    addressController);  },
                child: Text('Save',style: TextStyle(fontSize:25,fontWeight: FontWeight.bold,),),

              ),
            ),


        ]),
        )
    ), );
  }
}

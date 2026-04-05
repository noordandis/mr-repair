import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:project_2/Admin/my_profile_admin/profile_controller.dart';
import 'package:project_2/User/my_profile_user/profile_controller.dart';
import 'package:project_2/Worker/my_profile_worker/profile_controller.dart';
import 'package:project_2/constants.dart';
import 'package:http/http.dart' as http;


class Profile_a extends StatefulWidget {
  @override
  _Profile_a createState() => _Profile_a();
}

class _Profile_a extends State<Profile_a> {
  Profile_adminController controller = Get.find();
  TextEditingController fnameController = TextEditingController();
  TextEditingController lnameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController addressController = TextEditingController();

  Future<void> g_profile_admin() async {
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
  void initState() {
    super.initState();
    g_profile_admin();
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
                )
                ), controller:fnameController,
                onChanged: (value) {
                  fnameController.text = value;
                },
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
                ),controller:lnameController,
                onChanged: (value) {
                  lnameController.text = value;
                },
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
                ),controller:phoneController,
                onChanged: (value) {
                  phoneController.text = value;
                },
                keyboardType: TextInputType.number,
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
                onChanged: (value) {
                  emailController.text = value;
                },keyboardType: TextInputType.number,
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
                },keyboardType: TextInputType.text,
                style: TextStyle(
                    color: Colors.black87, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(
              height: 45,
            ),
            Row(
              children:[Container(

                margin: EdgeInsets.only(top: 5,left: 70,right: 20),
                child: ElevatedButton(

                  style: ElevatedButton.styleFrom(
                    primary: Colors.purple,
                    padding:EdgeInsets.only(left: 30,top: 20,right: 30,bottom: 20),
                    //  textStyle: TextStyle(
                    //      fontSize: 30,
                    //      fontWeight: FontWeight.bold)),
                  ),
                  onPressed: () { controller.p_profile_admin(phoneController.text,emailController.text,
                      fnameController,lnameController,addressController); },
                  child: Text('Save',style: TextStyle(fontSize:25,fontWeight: FontWeight.bold,),),

                ),
              ),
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
              ]
            ),

        ]),
        )
    ), );
  }
}


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import "package:get/get.dart";
import 'package:get/get_core/src/get_main.dart';

import '../../constants.dart';
import 'add_admin_controller.dart';

class Add_Admin extends StatefulWidget{
  @override
  _Add_Admin createState() => _Add_Admin();
}
class _Add_Admin extends State<Add_Admin> {
  Add_AdminController controller = Get.put(Add_AdminController());
  final  _formKey = GlobalKey<FormState>();
  var fname_controller = TextEditingController();
  var lname_controller = TextEditingController();
  var address_controller = TextEditingController();
  var phone_controller = TextEditingController();
  var email_controller = TextEditingController();
  var password_controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text(
          "Add Admin",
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
          key: _formKey,
          child: Column(
            children: [

              Container(
                  padding: EdgeInsets.all(5),
                 margin: EdgeInsets.all(5),
                color: Colors.white10,
                child: TextFormField(
                decoration: InputDecoration(
                  enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        width: 2,
                        color: Colors.black,
                      ),
                      borderRadius:
                      BorderRadius.circular(10.0)),
                  focusedBorder: UnderlineInputBorder(
                    borderSide:
                    BorderSide(color: Colors.black),
                  ),

   hintText:  ' fisrt name ..',
                  suffixIcon: Icon(
                    Icons.person,
                    color: Colors.black45,
                  ),
                ),
                  controller: fname_controller,
                  validator: (value) {

                    if (value!.isEmpty) {
                      return 'first name is required';
                    }},
                  onChanged:(value) {
      fname_controller.text = value!;
    },

                keyboardType: TextInputType.text,
                style: TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.bold),
              ),),
              Container(
                padding: EdgeInsets.all(5),
                margin: EdgeInsets.all(5),
                color: Colors.white10,
                child: TextFormField(
                  decoration: InputDecoration(
                    enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          width: 2,
                          color: Colors.black,
                        ),
                        borderRadius:
                        BorderRadius.circular(10.0)),
                    focusedBorder: UnderlineInputBorder(
                      borderSide:
                      BorderSide(color: Colors.black),
                    ),

                    hintText:  ' last name ..',
                    suffixIcon: Icon(
                      Icons.family_restroom,
                      color: Colors.black45,
                    ),
                  ),
                  controller: lname_controller,
                  validator: (value) {

                    if (value!.isEmpty) {
                      return 'last name is required';
                    }},
                  onChanged:(value) {
                    lname_controller.text = value!;
                  },
                  keyboardType: TextInputType.text,
                  style: TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.bold),
                ),),
              Container(
                padding: EdgeInsets.all(5),
                margin: EdgeInsets.all(5),
                color: Colors.white10,
                child: TextFormField(
                  decoration: InputDecoration(
                    enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          width: 2,
                          color: Colors.black,
                        ),
                        borderRadius:
                        BorderRadius.circular(10.0)),
                    focusedBorder: UnderlineInputBorder(
                      borderSide:
                      BorderSide(color: Colors.black),
                    ),

                    hintText:  ' address ..',
                    suffixIcon: Icon(
                      Icons.home_outlined,
                      color: Colors.black45,
                    ),
                  ),
                  controller: address_controller,
                  validator: (value) {

                    if (value!.isEmpty) {
                      return 'address is required';
                    }},
                  onChanged:(value) {
                    address_controller.text = value!;
                  },
                  keyboardType: TextInputType.text,
                  style: TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.bold),
                ),),
              Container(
                padding: EdgeInsets.all(5),
                margin: EdgeInsets.all(5),
                color: Colors.white10,
                child: TextFormField(
                  decoration: InputDecoration(
                    enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          width: 2,
                          color: Colors.black,
                        ),
                        borderRadius:
                        BorderRadius.circular(10.0)),
                    focusedBorder: UnderlineInputBorder(
                      borderSide:
                      BorderSide(color: Colors.black),
                    ),

                    hintText:  ' phone number ..',
                    suffixIcon: Icon(
                      Icons.call,
                      color: Colors.black45,
                    ),
                  ),
                  controller: phone_controller,
                  validator: (value) {

                    if (value!.isEmpty) {
                      return 'phone is required';
                    }},
                  onChanged:(value) {
                    phone_controller.text = value!;
                  },
                  keyboardType: TextInputType.number,
                  style: TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.bold),
                ),),
              Container(
                padding: EdgeInsets.all(5),
                margin: EdgeInsets.all(5),
                color: Colors.white10,
                  child: TextFormField(
                    decoration: InputDecoration(
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                            width: 2,
                            color: Colors.black,
                          ),
                          borderRadius:
                          BorderRadius.circular(10.0)),
                      focusedBorder: UnderlineInputBorder(
                        borderSide:
                        BorderSide(color: Colors.black),
                      ),

                      hintText:  ' email ..',
                      suffixIcon: Icon(
                        Icons.email,
                        color: Colors.black45,
                      ),
                    ),
                    controller: address_controller,
                    validator: (value) {

                      if (value!.isEmpty) {
                        return 'email is required';
                      }},
                    onChanged:(value) {
                      address_controller.text = value!;
                    },
                    keyboardType: TextInputType.emailAddress,
                    style: TextStyle(
                        color: Colors.black87,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              Container(
                padding: EdgeInsets.all(5),
                margin: EdgeInsets.all(5),
                color: Colors.white10,


                  child: TextFormField(
                    decoration: InputDecoration(
                      enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                            width: 2,
                            color: Colors.black,
                          ),
                          borderRadius:
                          BorderRadius.circular(10.0)),
                      focusedBorder: UnderlineInputBorder(
                        borderSide:
                        BorderSide(color: Colors.black),
                      ),

                      hintText:  ' password ..',
                      suffixIcon: IconButton(
                        color: Colors.black45,
                        onPressed: () {
                          setState(() {
                            controller.passwordvisible =
                            !controller.passwordvisible;
                          });
                        },
                        icon: Icon(controller.passwordvisible
                            ? Icons.visibility
                            : Icons.visibility_off),
                      ),
                    ),
                    controller: password_controller,
                    validator: (value) {
                      if (value!.isEmpty || value.length < 8) {
                        return 'Invalid password';
                      } else {
                        return null;
                      }
                    },    onSaved: (value) {
                    password_controller.text = value!;
                  },
                    keyboardType: TextInputType.text,
                    style: TextStyle(
                        color: Colors.black87,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              SizedBox(height: 25),
              Container(


                child: ElevatedButton(

                  style: ElevatedButton.styleFrom(
                    primary: Colors.purple,
                    padding: EdgeInsets.symmetric(horizontal: 55, vertical: 15),
                    //  textStyle: TextStyle(
                    //      fontSize: 30,
                    //      fontWeight: FontWeight.bold)),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      return;
                    }
                    controller.add_admin(fname_controller,lname_controller,phone_controller,address_controller,email_controller,password_controller);
                  },
                  child: Text('Add to save',style: TextStyle(fontSize:25,fontWeight: FontWeight.bold,),),

                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

}
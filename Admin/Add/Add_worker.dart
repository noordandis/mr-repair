import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';

import '../../constants.dart';
import 'add_worker_controller.dart';

class Add_Worker extends StatefulWidget{
  @override
  _Add_Worker createState() => _Add_Worker();
}
class _Add_Worker extends State<Add_Worker> {
  Add_workerController controller = Get.put(Add_workerController());
  final formKey = GlobalKey<FormState>();
  var fname_controller = TextEditingController();
  var service_name_controller=TextEditingController();
  var lname_controller = TextEditingController();
  var address_controller = TextEditingController();
  var phone_controller = TextEditingController();
  var email_controller = TextEditingController();
  var password_controller = TextEditingController();
  var status_controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text(
          "Add Worker",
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
          key: formKey,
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
                    " Services Name:",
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
                  value: controller.valueChoose,

                  onChanged: (newValue) {
                    controller.valueChoose =
                        newValue;
                    controller.update();

                    controller:service_name_controller;

                  },
                  items: controller.Service_Name.map(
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
                  controller: email_controller,
                  validator: (value) {

                    if (value!.isEmpty) {
                      return 'email is required';
                    }},
                  onChanged:(value) {
                    email_controller.text = value!;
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
              SizedBox(height: 25),
              Container(


                child: ElevatedButton(

                  style: ElevatedButton.styleFrom(
                    primary: Colors.purple,
                    padding: EdgeInsets.symmetric(horizontal: 55, vertical: 15),

                  ),
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      return;
                    }
                    controller.add_worker(fname_controller,lname_controller,service_name_controller,
                        phone_controller,address_controller,email_controller,password_controller,status_controller);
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
import 'dart:math';
import 'package:flutter_email_sender/flutter_email_sender.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_2/Admin/home_admin/home_admin.dart';
import 'package:project_2/Rigester/register_controller.dart';
import 'package:project_2/User/home_user/home_user.dart';
import 'package:project_2/Worker/home_worker/home_worker.dart';
import '../constants.dart';

class verification_Screen extends StatefulWidget {
  @override
  _verification_Screen createState() => _verification_Screen();
}

class _verification_Screen extends State<verification_Screen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _opacity;
  late Animation<double> _transform;

  @override
  void initState() {
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 3),
    );

    _opacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.ease,
      ),
    )
      ..addListener(() {
        setState(() {});
      });

    _transform = Tween<double>(begin: 2, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.fastLinearToSlowEaseIn,
      ),
    );

    _controller.forward();
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  RegisterController controller_ = Get.put(RegisterController());
  var Code_controller = TextEditingController();


  final  _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery
        .of(context)
        .size;
    return Scaffold(
      body: GetBuilder<RegisterController>(
          init: controller_,
          builder: (controller) {
            if (controller.showProgress) {
              return Center(child: CircularProgressIndicator());
            } else {
              return Form(
                key: _formKey,
                child: Container(
                  child: SingleChildScrollView(
                    child: SizedBox(
                      height: size.height,
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              firstbackcolor,
                              secondbackcolor,
                              thirdbackcolor
                            ],
                          ),
                        ),
                        child: Opacity(
                          opacity: _opacity.value,
                          child: Transform.scale(
                            scale: _transform.value,
                            child: Container(
                              width: size.width * .9,
                              height: size.width * 1.1,
                              decoration: BoxDecoration(
                                color: boxshadow,
                                borderRadius: BorderRadius.circular(15),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(.1),
                                    blurRadius: 90,
                                  ),
                                ],
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  SizedBox(),
                                  Text(
                                    'Verification Code',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.purple,
                                    ),
                                  ),
                                  Text(
                                    'Code Sent To Email',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.purple,
                                    ),
                                  ),
                                  SizedBox(),
                                  component1(

                                    'verification code...',
                                    true,
                                  ),

                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      component2(
                                          'verfiy',
                                          2.6
                                      ),
                                      SizedBox(width: size.width / 25),
                                    ],
                                  ),
                                  SizedBox(),

                                  SizedBox(),
                                  Visibility(
                                      maintainSize: true,
                                      maintainAnimation: true,
                                      maintainState: true,
                                      visible: controller.visible,
                                      child: Container(
                                          child: CircularProgressIndicator(
                                            color: Colors.white,
                                          ))),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),


                ),
              );
            }
          }),
    );
  }

  Widget component1( String hintText, bool isCode) {
    Size size = MediaQuery
        .of(context)
        .size;
    return Container(
      height: size.width / 8,
      width: size.width / 1.22,
      alignment: Alignment.center,

      padding: EdgeInsets.only(right: size.width / 30,left: 15),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(.05),
        borderRadius: BorderRadius.circular(10),
      ),

      child: TextFormField(

        style: TextStyle(color: Colors.black.withOpacity(.8)),


        keyboardType: isCode ? TextInputType.number : TextInputType.number,

        decoration: InputDecoration(

       border: InputBorder.none,
          hintMaxLines: 1,
          hintText: hintText,
          hintStyle:
          TextStyle(fontSize: 14, color: Colors.black.withOpacity(.5)),
        ),
        controller: Code_controller,
        validator: (value) {
          if (isCode) {
            // Validate email address format
            if (value!.isEmpty) {
              return 'Code is required';
            } else if (value.length<8||value.length>8) {
              return 'Must be 8 characters long';
            }

          }
          return null;
        },
        onSaved: (value) {
          Code_controller.text = value!;
        },
      ),
    );
  }


  Widget component2(String string, double width) {
    Size size = MediaQuery.of(context).size;
    return Stack(
        children: [
          Container(
            height: size.width / 8,
            width: size.width / width,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: login_register,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              string,
              style:
              TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
            ),
          ),
          ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  return;
                }

                if (Code_controller == controller_.generateVerificationCode()) {
                  String Role = 'admin';
                  switch (Role) {
                    case 'admin':
                      Navigator.push(context,
                          MaterialPageRoute(builder: (BuildContext context) {
                            return Home_Admin();
                          }));
                      break;
                    case 'user':
                      Navigator.push(context,
                          MaterialPageRoute(builder: (BuildContext context) {
                            return Home_User();
                          }));
                      break;
                    case 'worker':
                      Navigator.push(context,
                          MaterialPageRoute(builder: (BuildContext context) {
                            return Home_Worker();
                          }));
                      break;
                    default:
                      print('It is not a recognized Role.');
                  }

                } else {
                  // Code is incorrect, show error message
                }

               // controller_.loginUser();
              },
              child: null,
              style: ElevatedButton.styleFrom(
                primary: Color(0x0),
                padding: EdgeInsets.symmetric(horizontal: 75, vertical: 23),
                //  textStyle: TextStyle(
                //      fontSize: 30,
                //      fontWeight: FontWeight.bold)),
              )),
        ]);
  }
}


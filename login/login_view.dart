import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'dart:ui';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:project_2/Rigester/register_screen.dart';
import 'package:project_2/User/home_user/home_user.dart';
import 'package:project_2/constants.dart';
import 'login_controller.dart';
import 'package:get/get.dart';

class Login_Screen extends StatefulWidget {
  @override
  _Login_Screen createState() => _Login_Screen();
}

class _Login_Screen extends State<Login_Screen>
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

  LoginController controller_ = Get.find();
  var email_controller = TextEditingController();
  var password_controller = TextEditingController();

  final  _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery
        .of(context)
        .size;
    return Scaffold(
      body: GetBuilder<LoginController>(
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
                                        'Log In',
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.purple,
                                        ),
                                      ),
                                      SizedBox(),
                                      component1(
                                        Icons.email,
                                        'Email...',
                                        true,false,
                                      ),
                                      component2(
                                        Icons.lock_outline,
                                        'Password...',
                                        false,true,
                                        IconButton(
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
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          component3(
                                            'LOGIN',
                                            2.6
                                          ),
                                          SizedBox(width: size.width / 25),
                                        ],
                                      ),
                                      SizedBox(),
                                      RichText(
                                        text: TextSpan(
                                          text: 'Create a new Account',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 15,
                                          ),
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = () {
                                              Navigator.push(context,
                                                  MaterialPageRoute(builder: (BuildContext context) {
                                                    return Register_Screen();
                                                  }));
                                            },
                                        ),
                                      ),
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

  Widget component1(IconData icon, String hintText, bool isEmail,bool isPassword) {
    Size size = MediaQuery
        .of(context)
        .size;
    return Container(
      height: size.width / 8,
      width: size.width / 1.22,
      alignment: Alignment.center,
      padding: EdgeInsets.only(right: size.width / 30),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(.05),
        borderRadius: BorderRadius.circular(10),
      ),

         child: TextFormField(
                style: TextStyle(color: Colors.black.withOpacity(.8)),

           obscureText: isPassword,
           keyboardType: isEmail ? TextInputType.emailAddress : TextInputType.text,
                decoration: InputDecoration(
                  prefixIcon: Icon(
                    icon,
                    color: Colors.black.withOpacity(.7),
                  ),
                  border: InputBorder.none,
                  hintMaxLines: 1,
                  hintText: hintText,
                  hintStyle:
                  TextStyle(fontSize: 14, color: Colors.black.withOpacity(.5)),
                ),
            controller: email_controller,
           validator: (value) {
             if (isEmail) {
               // Validate email address format
               if (value!.isEmpty) {
                 return 'Email is required';
               } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                 return 'Please enter a valid email address';
               }
             } else {
               // Validate password length
               if (value!.isEmpty) {
                 return 'Password is required';
               } else if (value.length < 8) {
                 return 'Password must be at least 8 characters long';
               }
             }
             return null;
           },
           onSaved: (value) {
             email_controller.text = value!;
           },
         ),
    );
  }

  Widget component2(IconData icon, String hintText,bool isEmail, bool isPassword,
      IconButton icon_button) {
    Size size = MediaQuery
        .of(context)
        .size;
    return Container(
      height: size.width / 8,
      width: size.width / 1.22,
      alignment: Alignment.center,
      padding: EdgeInsets.only(right: size.width / 30),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(.05),
        borderRadius: BorderRadius.circular(10),
      ),

        child: TextFormField(
          style: TextStyle(color: Colors.black.withOpacity(.8)),
          obscureText: controller_.passwordvisible,
          decoration: InputDecoration(
            prefixIcon: Icon(
              icon,
              color: Colors.black.withOpacity(.7),
            ),
            suffixIcon: IconButton(icon: icon_button, onPressed: () {
              controller_.passwordvisible =
              !controller_.passwordvisible;
            },),
            border: InputBorder.none,
            hintMaxLines: 1,
            hintText: hintText,
            hintStyle:
            TextStyle(fontSize: 14, color: Colors.black.withOpacity(.5)),
          ),
          controller: password_controller,
          validator: (value) {
            if (isEmail) {
              // Validate email address format
              if (value!.isEmpty) {
                return 'Email is required';
              } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                return 'Please enter a valid email address';
              }
            } else {
              // Validate password length
              if (value!.isEmpty) {
                return 'Password is required';
              } else if (value.length < 8) {
                return 'Password must be at least 8 characters long';
              }
            }
            return null;
          },
          onSaved: (value) {
            password_controller.text = value!;
          },

        ),

    );
  }

  Widget component3(String string, double width) {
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
                // Navigator.push(context,
                //     MaterialPageRoute(builder: (BuildContext context) {
                //   return Home_User();
                // }));
                controller_.loginUser(email_controller.text,
                    password_controller.text);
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


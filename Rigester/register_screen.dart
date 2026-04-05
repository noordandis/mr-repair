import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'dart:ui';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:form_validator/form_validator.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:project_2/Rigester/register_controller.dart';
import 'package:project_2/constants.dart';
import 'package:get/get.dart';
import '../User/home_user/home_user.dart';

class Register_Screen extends StatefulWidget {
  @override
  _Register_Screen createState() => _Register_Screen();
}

class _Register_Screen extends State<Register_Screen>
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
  var email_controller = TextEditingController();
  var password_controller = TextEditingController();
  var address_controller = TextEditingController();
  var phone_controller = TextEditingController();
  var firstn_controller = TextEditingController();
  var lastn_controller = TextEditingController();
  final  formKey = GlobalKey<FormState>();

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
              return Form(key: formKey,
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
                              height: size.width * 1.5,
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
                                    'Register',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(),
                                  component1(Icons.account_circle, 'First Name...',
                                      true, false),
                                  component2(Icons.family_restroom, 'Last Name...',
                                      false, true),
                                  component3(
                                      Icons.home_outlined, 'Address...', true),
                                  component4(Icons.call, 'Phone Number...', true),
                                  component5(Icons.email, 'Email...', true, false),
                                  component6(
                                    Icons.lock_outline,
                                    'Password...',  false,
                                    true,  IconButton(
                                    onPressed: () {
                                      setState(() {
                                        controller_.passwordvisible =
                                        !controller_.passwordvisible;
                                      });
                                    },
                                    icon: Icon(controller_.passwordvisible
                                        ? Icons.visibility
                                        : Icons.visibility_off),
                                  ),


                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      component7('LOGIN', 2.6),
                                      SizedBox(width: size.width / 25),
                                    ],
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

  Widget component1(IconData icon, String hintText, bool isfname, bool islname) {
    Size size = MediaQuery.of(context).size;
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
        keyboardType: TextInputType.emailAddress,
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
        controller: firstn_controller,
        validator: (value) {
          if (isfname) {
            // Validate email address format
            if (value!.isEmpty) {
              return 'First Name is required';
            }
          } else {
            // Validate password length
            if (value!.isEmpty) {
              return 'Last Name is required';
            }
          }
          return null;
        },
        onSaved: (value) {
          firstn_controller.text = value!;
        },
      ),
    );
  }
  Widget component2(IconData icon, String hintText, bool isfname, bool islname) {
    Size size = MediaQuery.of(context).size;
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
        keyboardType: TextInputType.emailAddress,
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
        controller: lastn_controller,
        validator: (value) {
          if (islname) {
            // Validate email address format
            if (value!.isEmpty) {
              return 'Last Name is required';
            }
          } else {
            // Validate password length
            if (value!.isEmpty) {
              return 'First Name is required';
            }
          }
          return null;
        },
        onSaved: (value) {
          lastn_controller.text = value!;
        },
      ),
    );
  }
  Widget component3(IconData icon, String hintText, bool isaddress) {
    Size size = MediaQuery.of(context).size;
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
        keyboardType: TextInputType.emailAddress,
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
        controller: address_controller,
        validator: (value) {
          if (isaddress) {
            // Validate email address format
            if (value!.isEmpty) {
              return 'address is required';
            }
          }
          return null;
        },
        onSaved: (value) {
          address_controller.text = value!;
        },
      ),
    );
  }
  Widget component4(IconData icon, String hintText, bool isphone) {
    Size size = MediaQuery.of(context).size;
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
        keyboardType: TextInputType.number,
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
        controller: phone_controller,
        validator: (value) {

          if (isphone) {
            if (value!.isEmpty) {
              return 'Phone is required';}

              final RegExp regex = RegExp(r'^09\d{8}$');
              if (!value.startsWith('09') ) {
                return 'Please starting with 09';
    }
              if(value.length != 10){
                return'It does not exceed 10 digits';
              }
            }
          return null;
        },
        onSaved: (value) {
          phone_controller.text = value!;
        },
      ),
    );
  }
  Widget component5(IconData icon, String hintText, bool isEmail, bool isPassword) {
    Size size = MediaQuery.of(context).size;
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
        keyboardType: TextInputType.emailAddress,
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
            } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                .hasMatch(value)) {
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
  Widget component6(IconData icon, String hintText, bool isEmail, bool isPassword, IconButton icon_button) {
    Size size = MediaQuery.of(context).size;
    return Container(
      height: size.width / 8,
      width: size.width / 1.22,
      alignment: Alignment.center,
      padding: EdgeInsets.only(right: size.width / 30),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(.05),
        borderRadius: BorderRadius.circular(10),
      ),
      child:TextFormField(
          style: TextStyle(color: Colors.black.withOpacity(.8)),
          obscureText: controller_.passwordvisible,
          decoration: InputDecoration(
            prefixIcon: Icon(
              icon,
              color: Colors.black.withOpacity(.7),
            ),
            suffixIcon: IconButton(
              icon: icon_button,
              onPressed: () {
                controller_.passwordvisible = !controller_.passwordvisible;
              },
            ),
            border: InputBorder.none,
            hintMaxLines: 1,
            hintText: hintText,
            hintStyle:
                TextStyle(fontSize: 14, color: Colors.black.withOpacity(.5)),
          ),
          controller: password_controller,
          validator: (value) {
            if (isPassword) {
              // Validate email address format
              if (value!.isEmpty) {
                              return 'Password is required';
                            } else if (value.length < 8) {
                              return 'Password must be at least 8 characters long';
                            }

            } else {
              // Validate password length
              if (value!.isEmpty) {
                return 'Email is required';
              } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                  .hasMatch(value)) {
                return 'Please enter a valid email address';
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

  Widget component7(String string, double width ) {
    Size size = MediaQuery.of(context).size;
    return Stack(children: [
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
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
      ),
      ElevatedButton(
          onPressed: () {
            if (formKey.currentState!.validate()) {
            return;
          }
controller_.Rigester_User(firstn_controller,lastn_controller,
    address_controller,phone_controller,email_controller,password_controller);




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

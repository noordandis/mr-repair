import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:project_2/Admin/request_details/request_details_screen.dart';
import 'package:project_2/Worker/my_profile_worker/profile_screen.dart';

import '../../User/my_profile_user/profile_screen.dart';
import '../../constants.dart';
import '../../login/login_view.dart';
import '../Issues_worker/issues_worker_screen.dart';
import 'home_worker_screen_controller.dart';


class Home_worker_screen extends StatefulWidget {
  @override
  _Home_worker_screen createState() => _Home_worker_screen();
}

class _Home_worker_screen extends State<Home_worker_screen> {
  final GlobalKey<ScaffoldState> key = GlobalKey<ScaffoldState>();
  Home_worker_screenController controller = Get.find();
  TextEditingController phoneController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        key: key,
        endDrawer: Drawer(
          child: SingleChildScrollView(
            child: Column(
              children: <Widget>[
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [firstbackcolor, secondbackcolor, thirdbackcolor],
                    ),
                  ),
                  width: MediaQuery.of(context).size.width,
                  child: DrawerHeader(
                      padding: EdgeInsets.only(left: 45, top: 20),
                      child: Text(
                        "Mr Repair",
                        style: TextStyle(
                            fontSize: 45,
                            fontStyle: FontStyle.normal,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.15,
                            wordSpacing: 2.0),
                      )),
                ),

                Stack(children: [
                  Container(
                    width: MediaQuery.of(context).size.width,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        side: BorderSide(
                            color: Colors.purple,
                            width: 2,
                            style: BorderStyle.solid),
                        primary: Colors.white,
                        onPrimary: Colors.black,
                        padding: EdgeInsets.only(
                            top: 25, bottom: 25, left: 100, right: 130),
                      ),
                      onPressed: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (BuildContext context) {
                          return Login_Screen();
                        }));
                      },
                      child: Text(
                        'Log Out',
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.purple),
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.only(left: 210),
                    alignment: Alignment.bottomCenter,
                    margin: EdgeInsets.only(top: 25),
                    child: Icon(
                      Icons.logout,
                      size: 25,
                      color: Colors.purple,
                    ),
                  ),
                ]),
              ],
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Container(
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
                  Row(
              children: [
              Container(
              padding: EdgeInsets.only(left: 40, top: 40),
            child: Text("Requests..",
                style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white)),
          ),
          Container(
              padding: EdgeInsets.only(top: 35, left: 140),
            child: IconButton(
              icon: Icon(
                Icons.menu,
                color: Colors.white,
              ),
              onPressed: () {
                key.currentState!.openEndDrawer();
              },
            ),
            alignment: Alignment.topRight,
          ),
            ],),
              SizedBox(height: 20,),
                  Stack(
                    children: [

                      Container(

                        color: Colors.white54,
                        margin: EdgeInsets.all(10),
                        height:100,
                        width: MediaQuery.of(context).size.width,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            primary: Color(0x0),
                            padding: EdgeInsets.symmetric(
                                horizontal: 35, vertical: 13),
                            //  textStyle: TextStyle(
                            //      fontSize: 30,
                            //      fontWeight: FontWeight.bold)),
                          ),
                          onPressed: () {
                            Navigator.push(context,
                                MaterialPageRoute(builder: (BuildContext context) {
                                  return Issues_worker('');
                                }));
                          },
                          child: null,
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.all(15),
                        child: Row(
                          children: [
                            Container(
                              child: Column(
                                children: [
                                  Container(
                                    margin: EdgeInsets.all(15),
                                    child: Text('$addressController',style: TextStyle(
                                      color: Colors.purple,fontSize: 15,fontWeight: FontWeight.bold
                                    ),),
                                  ),
                                  Container(
                                    margin: EdgeInsets.all(10),
                                    child: Text('$phoneController',style: TextStyle(
                                        color: Colors.indigo,fontSize: 18,fontWeight: FontWeight.bold
                                    ),),
                                  ),
                                ],
                              ),
                            ),
                           ],
                        ),
                      )
                    ],
                  ),
                ],
              )),
        ),
      ),
    );
  }
}
/*

    ),
             Container(
               child: Column(
                 children: [
                   SizedBox(height: 20,),
Container(
  color: Colors.white54,
  margin: EdgeInsets.all(10),

  child: Column(
    children: [
      Container(
        child: Row(
          children: [
            ////image
            Container(),
            //sevicename/desc
            Container(
              child: Column(
                children: [
                  Container(

                    child: Text('sdfghjkl;cvbnmdfghujk'),
                  height: MediaQuery.of(context).size.height,
                    width: MediaQuery.of(context).size.width,
                  ),
                  Container(child: Text('qwertyuiop[poiuytrewqasdfghjkl;zxcvbnm,.asdfghjklwertyuioxcvbnmrtyuiodfghjkcvbnm',),
                      height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
                   ),
                ],
              ),
            )
          ],
        ),
      ),
      Container(
        child: Row(
          children: [
            Container(child: Text('asdfghjkxcvbnm,'),      height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,),
            Container(child: Text('85236974125',),      height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,),
          ],
        ),
      ),
      Container(
        child: Text(''),),

      ),
    ],
  ),
)
                 ],
               ),
             )
   */

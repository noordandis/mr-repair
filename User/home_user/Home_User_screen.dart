
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:project_2/login/login_view.dart';

import '../../constants.dart';
import '../Order_details/Order_details_screen.dart';
import '../my_profile_user/profile_screen.dart';
import 'Home_user_controller.dart';


class Home_User_screen extends StatefulWidget {
  @override
  _Home_User_screen createState() => _Home_User_screen();
}

class _Home_User_screen extends State<Home_User_screen> {
  final GlobalKey<ScaffoldState> key = GlobalKey<ScaffoldState>();
  Home_UserController controller = Get.put(Home_UserController());

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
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
                Stack(
                    children:[
                      Container(
                        width: MediaQuery.of(context).size.width,
                        // margin: EdgeInsets.only(top: 150),
                        child: ElevatedButton(style: ElevatedButton.styleFrom(
                          side: BorderSide(
                              color: Colors.purple,
                              width: 2,
                              style: BorderStyle.solid),
                          primary: Colors.white,
                          onPrimary: Colors.black,

                          padding: EdgeInsets.only(
                              top: 25, bottom: 25,left: 90,right: 120),

                        ),
                          onPressed: () {      Navigator.push(context,
                              MaterialPageRoute(builder: (BuildContext context) {
                                return Profile_u()
                                ;
                              }));}, child: Text('My Profile',style: TextStyle(
                              fontSize: 15,fontWeight: FontWeight.bold,color: Colors.purple
                          ),),

                        ),
                      ),
                      Container(
                        padding: EdgeInsets.only(left: 210),
                        alignment: Alignment.bottomCenter,

                        margin: EdgeInsets.only(top: 22),
                        child: Icon(Icons.person,size: 25,color: Colors.purple,),
                      ),
                    ]),
                Stack(
                children:[
                   Container(
                     width: MediaQuery.of(context).size.width,

                    child: ElevatedButton(style: ElevatedButton.styleFrom(
                      side: BorderSide(
                          color: Colors.purple,
                          width: 2,
                          style: BorderStyle.solid),
                      primary: Colors.white,
                      onPrimary: Colors.black,

                      padding: EdgeInsets.only(
                          top: 25, bottom: 25,left: 100,right: 130),

                     ),
                      onPressed: () {      Navigator.push(context,
                      MaterialPageRoute(builder: (BuildContext context) {
                        return Login_Screen();
                      }));}, child: Text('Log Out',style: TextStyle(
                    fontSize: 15,fontWeight: FontWeight.bold,color: Colors.purple
                ),),

                ),
                  ),
                  Container(
                    padding: EdgeInsets.only(left: 210),
                    alignment: Alignment.bottomCenter,

                    margin: EdgeInsets.only(top: 25),
                    child: Icon(Icons.logout,size: 25,color: Colors.purple,),
                  ),
                ]),
              ],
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
          child: Column(children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.only(left: 110, top: 40),
                  child: Text(" SERVICES ",
                      style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                ),
                Container(
                  padding: EdgeInsets.only(top: 35, left: 65),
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
              ],
            ),
            SizedBox(
              height: 40,
              width: 10,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Stack(
                  children: [
                    Container(
                      child: Image.network(
                        'https://png.pngtree.com/png-clipart/20190920/original/pngtree-worker-decoration-moving-plank-png-material-png-image_4661885.jpg',
                        width: 150,
                        height: 160,
                      ),
                      margin: EdgeInsets.all(10),
                    ),
                    Container(
                      padding: EdgeInsets.only(top: 12, left: 10),
                      child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            primary: Colors.white12,
                            onPrimary: Colors.black,
                            side: BorderSide(
                                color: Colors.black,
                                width: 5,
                                style: BorderStyle.solid),
                            padding: EdgeInsets.only(
                                top: 70, bottom: 35, right: 8, left: 14),
                          ),
                          onPressed: () {

                            Navigator.push(context , MaterialPageRoute(
                                builder: (BuildContext context) {
                                  return Order_Details('Furniture Maintenance');
                                }));
                          },
                          child: Text(
                            ' Furniture \n Maintenance',
                            style: TextStyle(
                                fontSize: 20,
                                color: Colors.black,
                                fontWeight: FontWeight.bold),
                          )

                      ),
                    ),
                  ],
                ),
                Stack(
                  children: [
                    Container(
                      child: Image.network(
                        'https://png.pngtree.com/png-clipart/20200224/original/pngtree-air-conditioner-repair-worker-vector-young-happy-male-technician-gesturing-isolated-png-image_5204882.jpg',
                        width: 150,
                        height: 160,
                      ),
                      margin: EdgeInsets.all(10),
                    ),
                    Container(
                      padding: EdgeInsets.only(top: 10, left: 10),
                      child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            primary: Colors.white12,
                            onPrimary: Colors.black,
                            side: BorderSide(
                                color: Colors.black,
                                width: 5,
                                style: BorderStyle.solid),
                            padding: EdgeInsets.only(
                                top:40, bottom: 18, right: 10, left: 20.5),
                          ),
                          onPressed: () {

                            Navigator.push(context , MaterialPageRoute(
                                builder: (BuildContext context) {
                                  return Order_Details('Air Conditioning and Cooling');
                                }));
                          },
                          child: Text(
                            'Air\nConditioning\n      &\nCooling',
                            style: TextStyle(
                                fontSize: 20,
                                color: Colors.black,
                                fontWeight: FontWeight.bold),
                          )),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Stack(
                  children: [
                    Container(
                      child: Image.network(
                        'https://png.pngtree.com/element_our/20200703/ourlarge/pngtree-electrician-is-repairing-the-electricity-tower-image_2301395.jpg',
                        fit: BoxFit.fitHeight,
                        width: 150,
                        height: 160,
                      ),
                      margin: EdgeInsets.all(10),
                    ),
                    Container(
                      padding: EdgeInsets.only(top: 8, left: 10),
                      child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            primary: Colors.white10,
                            onPrimary: Colors.black,
                            side: BorderSide(
                                color: Colors.black,
                                width: 5,
                                style: BorderStyle.solid),
                            padding: EdgeInsets.only(
                                top: 68, bottom: 46, right: 22, left: 30),
                          ),
                          onPressed: () {

                            Navigator.push(context , MaterialPageRoute(
                                builder: (BuildContext context) {
                                  return Order_Details('Electrical Services ');
                                }));
                          },
                          child: Text(
                            ' Electrical \n Services ',
                            style: TextStyle(
                                fontSize: 20,
                                color: Colors.black,
                                fontWeight: FontWeight.bold),
                          )),
                    ),
                  ],
                ),
                Stack(
                  children: [
                    Container(
                      child: Image.network(
                        'https://png.pngtree.com/png-clipart/20220729/original/pngtree-repair-work-help-people-craftsman-png-image_8430704.png',
                        fit: BoxFit.cover,
                        width: 150,
                        height: 160,
                      ),
                      margin: EdgeInsets.all(10),
                    ),
                    Container(
                      padding: EdgeInsets.only(top: 10, left: 10),
                      child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            primary: Colors.white12,
                            onPrimary: Colors.black,
                            side: BorderSide(
                                color: Colors.black,
                                width: 5,
                                style: BorderStyle.solid),
                            padding: EdgeInsets.only(
                                top: 67, bottom: 45, right: 18, left: 25.5),
                          ),
                          onPressed: () {

                            Navigator.push(context , MaterialPageRoute(
                                builder: (BuildContext context) {
                                  return Order_Details('Electronic Equipment');
                                }));
                          },
                          child: Text(
                            ' Electronic \n Equipment',
                            style: TextStyle(
                                fontSize: 20,
                                color: Colors.black,
                                fontWeight: FontWeight.bold),
                          )),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Stack(
                  children: [
                    Container(
                      child: Image.network(
                        'https://png.pngtree.com/png-clipart/20221020/original/pngtree-solar-power-plant-maintenance-png-image_8708273.png',
                        fit: BoxFit.cover,
                        width: 150,
                        height: 160,
                      ),
                      margin: EdgeInsets.all(10),
                    ),
                    Container(
                      padding: EdgeInsets.only(top: 8, left: 10),
                      child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            primary: Colors.white12,
                            onPrimary: Colors.black,
                            side: BorderSide(
                                color: Colors.black,
                                width: 5,
                                style: BorderStyle.solid),
                            padding: EdgeInsets.only(
                                top: 70, bottom: 47, right: 39, left: 42),
                          ),
                          onPressed: () {

                             Navigator.push(context , MaterialPageRoute(
                                builder: (BuildContext context) {
                                  return Order_Details('Solar Energy');
                                }));
                          },
                          child: Text(
                            ' Solar\n Energy',
                            style: TextStyle(
                                fontSize: 20,
                                color: Colors.black,
                                fontWeight: FontWeight.bold),
                          )),
                    ),
                  ],
                ),
                Stack(
                  children: [
                    Container(
                      child: Image.network(
                        'https://png.pngtree.com/png-clipart/20220614/original/pngtree-plumbing-service-with-plumber-workers-repair-png-image_8008422.png',
                        fit: BoxFit.fill,
                        width: 150,
                        height: 160,
                      ),
                      margin: EdgeInsets.all(10),
                    ),
                    Container(
                      padding: EdgeInsets.only(top: 10, left: 10),
                      child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            primary: Colors.white12,
                            onPrimary: Colors.black,
                            side: BorderSide(
                                color: Colors.black,
                                width: 5,
                                style: BorderStyle.solid),
                            padding: EdgeInsets.only(
                                top: 58, bottom: 32, right: 20, left: 27),
                          ),
                          onPressed: () {

                            Navigator.push(context , MaterialPageRoute(
                                builder: (BuildContext context) {
                                  return Order_Details('Plumbing & Sanitary');
                                }));
                          },
                          child: Text(
                            '  Plumbing \n        &\n  Sanitary',
                            style: TextStyle(
                                fontSize: 20,
                                color: Colors.black,
                                fontWeight: FontWeight.bold),
                          )),
                    ),
                  ],
                ),
              ],
            ),
          ]),
        ),
      ),
    );
  }
}
//
// String service_name='';
// void  choise_service(String id,)async{
//
//   if (id=='1')
//     service_name='Furinture Maintenance';
//   if (id=='2')
//     service_name='Paint';
//   if (id=='3')
//     service_name='Electrical Services';
//
//   if (id=='4')
//     service_name='Electronic Equipment';
//
//   if (id=='5')
//     service_name='Solar Energy';
//
//   if (id=='6')
//     service_name='Plumbing & Sanitary';
//
//
//   // Navigator.push(context as BuildContext, MaterialPageRoute(
//   //     builder: (BuildContext context) {
//   //       return Order_Details();
//   //     }));
//
// }
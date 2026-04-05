import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../Contact/contact_screen.dart';
import '../History_user/History_screen.dart';
import '../current_history/current_history_screen.dart';
import 'Home_User_screen.dart';
import 'Home_u_controller.dart';
import 'Home_user_controller.dart';
class Home_User extends StatefulWidget{
  @override
  _Home_User createState() => _Home_User();

}
class _Home_User extends State<Home_User>{
  int currentindex=0;
  List<Widget>screens=[

    Home_User_screen(),
    History_User(),
    History_c(),
    Contact(),
  ];
  Home_UController controller = Get.put(Home_UController());
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body:screens[currentindex] ,
        bottomNavigationBar: CurvedNavigationBar(
          height: 50,
          color: Color(0xFF7F1F9A),
          backgroundColor: Colors.white,
          items: [

            CurvedNavigationBarItem(
              child: Icon(Icons.home,color: Colors.white,),
              label: 'Home',
            ),
           CurvedNavigationBarItem(
              child: Icon(Icons.my_library_books_sharp,color:Colors.white,),
              label: 'History',
            ),
            CurvedNavigationBarItem(
              child: Icon(Icons.access_time_sharp,color:Colors.white,),
              label: 'Request',
            ), CurvedNavigationBarItem(
              child: Icon(Icons.call,color: Colors.white,),
              label: 'Contact',
            ),
          ],
          onTap: (index){
            setState(() {
              currentindex=index;
            });
          },
        ),

      ),
    );
  }

}
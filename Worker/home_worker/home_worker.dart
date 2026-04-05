import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:project_2/Worker/home_worker/home_worker_screen.dart';

import '../../Admin/show_issues/show_issue_screen.dart';
import '../Issues_worker/issues_worker_screen.dart';
import '../my_profile_worker/profile_screen.dart';




class Home_Worker extends StatefulWidget {
  @override
  _Home_Worker createState() => _Home_Worker();
}

class _Home_Worker extends State<Home_Worker> {
  int currentindex = 0;
  List<Widget> screens = [
Home_worker_screen(),
    Profile_w(),
    Issues_worker(''),

  ];
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: screens[currentindex],
        bottomNavigationBar: CurvedNavigationBar(
          height: 50,
          color: Color(0xFF7F1F9A),
          backgroundColor: Colors.white,
          items: [
            CurvedNavigationBarItem(
              child: Icon(
                Icons.home,
                color: Colors.white,
              ),
              label: 'Home',
            ),
            CurvedNavigationBarItem(
              child: Icon(
                Icons.my_library_books,
                color: Colors.white,
              ),
              label: 'History',
            ),
            CurvedNavigationBarItem(
              child: Icon(
                Icons.build,
                color: Colors.white,
              ),
              label: 'Issues',
            ),

          ],
          onTap: (index) {
            setState(() {
              currentindex = index;
            });
          },
        ),
      ),
    );
  }
}

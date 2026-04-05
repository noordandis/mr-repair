import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:project_2/Admin/Add/Choose_add.dart';
import 'package:project_2/Admin/choose_worker/choose_worker_screen.dart';
import 'package:project_2/Admin/home_admin/home_admin_screen.dart';

import '../show_issues/show_issue_screen.dart';

class Home_Admin extends StatefulWidget {
  @override
  _Home_Admin createState() => _Home_Admin();
}

class _Home_Admin extends State<Home_Admin> {
  int currentindex = 0;
  List<Widget> screens = [
    Home_Admin_screen(),
    Choose_Worker_Admin(),
    Choose_Add(),
    Show_Issues(),
  ];

  // Home_UController controller = Get.put(Home_UController());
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
                Icons.person,
                color: Colors.white,
              ),
              label: 'Worker',
            ),
            CurvedNavigationBarItem(
              child: Icon(
                Icons.add,
                color: Colors.white,
              ),
              label: 'Add',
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

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_2/Admin/history_admin/history_admin_screen.dart';

import '../../User/my_profile_user/profile_screen.dart';
import '../../constants.dart';
import '../../login/login_view.dart';
import '../show_worker/show_worker.dart';
import 'choose_worker_controller.dart';

class Choose_Worker_Admin extends StatefulWidget{

  @override
  _Choose_Worker_Admin createState() => _Choose_Worker_Admin();
}
class _Choose_Worker_Admin extends State<Choose_Worker_Admin> {

  Choose_Worker_AdminController controller = Get.put(Choose_Worker_AdminController());

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(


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
                  padding: EdgeInsets.only(left: 30, top: 40),
                  child: Text("Choose an worker ",
                      style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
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
                                top: 70, bottom: 44, right: 14, left: 14),
                          ),
                          onPressed: () {

                            Navigator.push(context , MaterialPageRoute(
                                builder: (BuildContext context) {
                                  return Show_worker('Furniture Maintenance');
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
                                top:40, bottom: 25, right: 20.5, left: 20.5),
                          ),
                          onPressed: () {

                            Navigator.push(context , MaterialPageRoute(
                                builder: (BuildContext context) {
                                  return Show_worker('Air Conditioning and Cooling');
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
                                top: 68, bottom: 50, right: 30, left: 30),
                          ),
                          onPressed: () {

                            Navigator.push(context , MaterialPageRoute(
                                builder: (BuildContext context) {
                                  return Show_worker('Electrical Services ');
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
                                top: 67, bottom: 51, right: 25, left: 25.5),
                          ),
                          onPressed: () {

                            Navigator.push(context , MaterialPageRoute(
                                builder: (BuildContext context) {
                                  return Show_worker('Electronic Equipment');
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
                                top: 70, bottom: 52, right: 42, left: 42),
                          ),
                          onPressed: () {

                            Navigator.push(context , MaterialPageRoute(
                                builder: (BuildContext context) {
                                  return Show_worker('Solar Energy');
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
                                top: 58, bottom: 41, right: 27, left: 27),
                          ),
                          onPressed: () {

                            Navigator.push(context , MaterialPageRoute(
                                builder: (BuildContext context) {
                                  return Show_worker('Plumbing & Sanitary');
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
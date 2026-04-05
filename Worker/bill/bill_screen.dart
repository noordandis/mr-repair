import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:project_2/Worker/home_worker/home_worker.dart';
import '../../constants.dart';
import 'package:url_launcher/url_launcher.dart';

import 'bill_controller.dart';

class Bill extends StatefulWidget {
  @override
  _Bill createState() => _Bill();
}

class _Bill extends State<Bill> {
 BillController controller = Get.put(BillController());
 TextEditingController Biil_controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
 child: Column(
   children: [
   Container(
     child: Text('{$Biil_controller} SP',  style: TextStyle(
     fontSize: 45,
     fontStyle: FontStyle.normal,
     color: Colors.white,
     fontWeight: FontWeight.bold,
     letterSpacing: 1.15,
     wordSpacing: 2.0),
      ),),

     Container(

       child: ElevatedButton(    style: ElevatedButton.styleFrom(
         primary: Colors.purple,
         padding: EdgeInsets.symmetric(horizontal: 55, vertical: 15),

       ),
         onPressed: () {     Navigator.push(context,
           MaterialPageRoute(builder: (BuildContext context) {
             return Home_Worker()
             ;
           })); }, child: Text('Ok',style: TextStyle(fontSize:25,fontWeight: FontWeight.bold,),),

       ),
     )
   ],
 ),

      ),
    );
  }

}

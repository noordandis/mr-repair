import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:project_2/Admin/Add/Add_admin.dart';
import 'package:project_2/Admin/Add/Add_worker.dart';
import 'package:project_2/Admin/Add/add_issues%20with%20price.dart';

import '../../constants.dart';

class Choose_Add extends StatefulWidget{
  @override
  _Choose_Add createState() => _Choose_Add();
}
class _Choose_Add extends State<Choose_Add> {
  @override
  Widget build(BuildContext context) {
return Scaffold(
  appBar: AppBar(
    backgroundColor: Colors.purple,
    title: Text(
      'Choose to Add',
      style: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
        fontSize: 20,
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
      child: SingleChildScrollView(
        child: Column(
            children: [

            Container(
              child: Stack(
                children: [
                  Container(

                    padding: EdgeInsets.only(left: 5,right: 5),
                    child: Image.network(
                      'https://www.sayidaty.net/sites/default/files/styles/600x380/public/2019/06/27/5468061-919482037.jpg',
                      fit: BoxFit.fill,
                      width: MediaQuery.of(context).size.width,
                        height: 200,
                    ),
                       margin: EdgeInsets.only(top: 20),
                    // color: Colors.red,
                  ),
                  Container(
                 margin: EdgeInsets.only(top: 20,left: 2),
                  child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        primary: Colors.white12,
                        onPrimary: Colors.black,
                        side: BorderSide(
                            color: Colors.black,
                            width: 5,
                            style: BorderStyle.solid),
                       padding: EdgeInsets.only(top: 90, bottom: 90,left: 145,right: 145),
                      ),
                      onPressed: () {

                        Navigator.push(context , MaterialPageRoute(
                            builder: (BuildContext context) {
                              return Add_Admin();
                            }));
                      },
                      child: Text(
                        'Add Admin',
                        style: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                            fontWeight: FontWeight.bold),
                      )

                  ),
                ),


                    ],
                  ),),
              SizedBox(height: 1,),
              Container(
                child: Stack(
                  children: [
                    Container(
                      padding: EdgeInsets.only(left: 5,right: 5),
                    child: Image.network(
                      'https://daleel-uae.com/wp-content/uploads/2020/03/discounts-on-handyman-services-from-abigail-general-maintenance-cleaning-abu-dhabi-1-in-mussafah-5cee7f34c52f3_original.jpeg',
                      fit: BoxFit.fill,
                      width: MediaQuery.of(context).size.width,
                      height: 200,
                    ),
                    margin: EdgeInsets.only(top: 15,bottom: 8),

                  ),
                    Container(
                      margin: EdgeInsets.only(top: 10,left: 2),
                      child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            primary: Colors.white12,
                            onPrimary: Colors.black,
                            side: BorderSide(
                                color: Colors.black,
                                width: 5,
                                style: BorderStyle.solid),
                            padding: EdgeInsets.only(top:95, bottom: 89,left: 140,right: 140),
                          ),
                          onPressed: () {

                            Navigator.push(context , MaterialPageRoute(
                                builder: (BuildContext context) {
                                  return Add_Worker();
                                }));
                          },
                          child: Text(
                            'Add Worker',
                            style: TextStyle(
                                fontSize: 20,
                                color: Colors.black,
                                fontWeight: FontWeight.bold),
                          )

                      ),
                    ),


                  ],
                ),),SizedBox(height: 1,),
              Container(
                child: Stack(
                  children: [ Container(     padding: EdgeInsets.only(left: 5,right: 5),
                    child: Image.network(
                      'https://engaz-altamauz.com/wp-content/uploads/2021/02/%D8%B4%D8%B1%D9%83%D8%A9-%D8%B5%D9%8A%D8%A7%D9%86%D8%A9-%D8%B9%D8%A7%D9%85%D8%A9-%D9%81%D9%8A-%D8%AF%D8%A8%D9%8A.jpg',
                      fit: BoxFit.fill,
                      width: MediaQuery.of(context).size.width,
                      height: 200,
                    ),
                    margin: EdgeInsets.only(top: 10),
                  ),
                    Container(
                      margin: EdgeInsets.only(top: 5,left: 2),
                      child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            primary: Colors.white12,
                            onPrimary: Colors.black,
                            side: BorderSide(
                                color: Colors.black,
                                width: 5,
                                style: BorderStyle.solid),
                            padding: EdgeInsets.only(top: 97, bottom: 97,left: 150,right: 150),
                          ),
                          onPressed: () {

                            Navigator.push(context , MaterialPageRoute(
                                builder: (BuildContext context) {
                                  return Add_issues();
                                }));
                          },
                          child: Text(
                            'Add Issue',
                            style: TextStyle(
                                fontSize: 20,
                                color: Colors.black,
                                fontWeight: FontWeight.bold),
                          )

                      ),
                    ),

SizedBox(height: 30,)
                  ],
                ),)
                ],
              ),
      )
          ),
);
  }

}
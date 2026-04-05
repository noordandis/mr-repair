
import 'dart:convert';


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../../constants.dart';
import 'issues_edit_controller.dart';

class Issues_edit extends StatefulWidget{
  _Issues_edit createState() => _Issues_edit();

}
class _Issues_edit extends State<Issues_edit>{
  Issues_edit_Controller controller = Get.find();
  final formKey = GlobalKey<FormState>();

  TextEditingController name_issueController = TextEditingController();
  TextEditingController priceController = TextEditingController();


  Future<void> g_Issues_edit() async {
    final url = Uri.parse('https://example.com/api/data');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final name_issue = data['name_issue'];
      final price = data['price'];


      setState(() {
        name_issueController.text = name_issue;
        priceController.text = price;

      });


    }
  }

  @override
  void initState() {
    super.initState();
    g_Issues_edit();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text(
          'Edit Issue',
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
          child: Column(children: [
            Container(
              padding: EdgeInsets.all(5),
              margin: EdgeInsets.all(5),
              color: Colors.white10,
              child: TextField(
                decoration: InputDecoration(
                  enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        width: 2,
                        color: Colors.black,
                      ),
                      borderRadius:
                      BorderRadius.circular(10.0)),
                  focusedBorder: UnderlineInputBorder(
                    borderSide:
                    BorderSide(color: Colors.black),
                  ),

                  hintText:  ' issue name ..',
                  suffixIcon: Icon(
                    Icons.home_repair_service,
                    color: Colors.black45,
                  ),
                ),
                controller:name_issueController,
                onChanged: (value) {
                  name_issueController.text = value;
                },
                keyboardType: TextInputType.text,
                style: TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.bold),
              ),),
            Container(
              padding: EdgeInsets.all(5),
              margin: EdgeInsets.all(5),
              color: Colors.white10,
              child: TextField(
                decoration: InputDecoration(
                  enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        width: 2,
                        color: Colors.black,
                      ),
                      borderRadius:
                      BorderRadius.circular(10.0)),
                  focusedBorder: UnderlineInputBorder(
                    borderSide:
                    BorderSide(color: Colors.black),
                  ),

                  hintText:  ' price ..',
                  suffixIcon: Icon(
                    Icons.money,
                    color: Colors.black45,
                  ),
                ),
                controller:priceController,
                onChanged: (value) {
                  priceController.text = value;
                },
                keyboardType: TextInputType.number,
                style: TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.bold),
              ),),



            SizedBox(height: 65),
            Container(


              child: Row(
                children:[
                  Container(
                    margin: EdgeInsets.only(top: 5,left: 70,right: 20),
                    child: ElevatedButton(

                      style: ElevatedButton.styleFrom(
                        primary: Colors.purple,
                        padding:EdgeInsets.only(left: 30,top: 20,right: 30,bottom: 20),
                        //  textStyle: TextStyle(
                        //      fontSize: 30,
                        //      fontWeight: FontWeight.bold)),
                      ),
                      onPressed: () { controller.p_Issues_edit(name_issueController,priceController); },
                      child: Text('Save',style: TextStyle(fontSize:25,fontWeight: FontWeight.bold,),),

                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 5,left: 80,right: 0),
                    child: IconButton(

                      style: ElevatedButton.styleFrom(
                        primary: Color(0xFFEADFE3),
                        padding: EdgeInsets.only(left: 10,top: 5,right: 10,bottom: 10),

                        //  textStyle: TextStyle(
                        //      fontSize: 30,
                        //      fontWeight: FontWeight.bold)),
                      ),
                      onPressed: () { controller.sendCommandAndDelete();  }, icon: Icon(Icons.delete,
                      size: 40,color: Color(0xFF626265),
                    ),
                      // child: Text('Delete',style: TextStyle(fontSize:15,fontWeight: FontWeight.bold,),),

                    ),
                  ),

                ],
              ),
            ),
          ]),
        ),

    );
  }
}
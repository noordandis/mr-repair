import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants.dart';
import 'add_issues with price_controller.dart';

class Add_issues extends StatefulWidget{
  @override
  _Add_issues createState() => _Add_issues();
}
class _Add_issues extends State<Add_issues> {
  Add_issueewithprice_Controller controller = Get.put(Add_issueewithprice_Controller());
  var service_name_controller = TextEditingController();
  var issue_name_controller = TextEditingController();
  var issue_price_controller = TextEditingController();
  final  _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text(
          "Add Issues with Price",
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
          key: _formKey,
          child: Column(
            children: [
              SizedBox(height: 20,),
              Container(
                margin: EdgeInsets.all(15),
                padding: EdgeInsets.only(
                    left: 3, right: 5, top: 10, bottom: 10),
                height: 55,
                decoration: BoxDecoration(
                    border:
                    Border.all(color: Colors.black45),
                    borderRadius:
                    BorderRadius.circular(5.0)),

                      child: DropdownButton(
                        hint: Text(
                          " Services Name:",
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        ),
                        icon: Icon(
                          Icons.arrow_downward,
                          color: Colors.black,
                        ),
                        // isExpanded: true,
                        underline: SizedBox(),
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,fontWeight: FontWeight.bold),
                        value: controller.valueChoose,
                        onChanged: (newValue) {
                          controller.valueChoose =
                              newValue;
                          controller.update();

                          controller:service_name_controller;

                        },
                        items: controller.Service_Name.map(
                              (valueItem7) {
                            return DropdownMenuItem(
                              value: valueItem7,
                              child: Text(valueItem7),
                            );
                          },
                        ).toList(),
                      ),

              ),
              Container(
                padding: EdgeInsets.all(5),
                margin: EdgeInsets.all(5),
                color: Colors.white10,
                child: TextFormField(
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
                  controller: issue_name_controller,
                  validator: (value) {

                    if (value!.isEmpty) {
                      return 'issue name is required';
                    }},
                  onChanged:(value) {
                    issue_name_controller.text = value!;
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
                child: TextFormField(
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
                  controller: issue_price_controller,
                  validator: (value) {

                    if (value!.isEmpty) {
                      return 'price is required';
                    }},
                  onChanged:(value) {
                    issue_price_controller.text = value!;
                  },
                  keyboardType: TextInputType.number,
                  style: TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.bold),
                ),),



              SizedBox(height: 65),
              Container(


                child: ElevatedButton(

                  style: ElevatedButton.styleFrom(
                    primary: Colors.purple,
                    padding: EdgeInsets.symmetric(horizontal: 55, vertical: 15),
                    //  textStyle: TextStyle(
                    //      fontSize: 30,
                    //      fontWeight: FontWeight.bold)),
                  ),
                  onPressed: () {      if (_formKey.currentState!.validate()) {
                    return;
                  }
                    controller.add_issue(service_name_controller,issue_name_controller,issue_price_controller); },
                  child: Text('Add to save',style: TextStyle(fontSize:25,fontWeight: FontWeight.bold,),),

                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

}
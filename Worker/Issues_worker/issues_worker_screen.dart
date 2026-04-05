import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:project_2/Worker/Issues_worker/isselected_issue.dart';

import '../../constants.dart';
import 'issues_worker_controller.dart';

class Issues_worker extends StatefulWidget {
  String service_name;

  Issues_worker(this.service_name);

  @override
  State<StatefulWidget> createState() {
    return _Issues_worker(this.service_name);
  }
}

class _Issues_worker extends State<Issues_worker> {
  String service_name;

  _Issues_worker(this.service_name);
  Issues_worker_Controller controller = Get.find();
  TextEditingController name_issueController = TextEditingController();
  TextEditingController priceController = TextEditingController();

  Future<void> getIssue() async {
    try {
      final response = await http.get(Uri.parse('https://example.com/workers'));
      final responseData = json.decode(response.body) as List<dynamic>;
      List<selected_issue> fetchedWorker = [];
      responseData.forEach((workerData) {
        final selectedWorker = selected_issue(
            workerData['name'],
            workerData['price'],
            false
        );
        fetchedWorker.add(selectedWorker);
      });
      setState(() {
        controller.issue = fetchedWorker;
      });
    } catch (error) {
      throw (error);
    }
    @override
    void initState() {
      super.initState();
      getIssue();
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text(
          service_name,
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
        child:  Column(

          children:[          SizedBox(height: 15,),
            Container(
            color: Colors.white24,
            margin: EdgeInsets.all(2),
padding: EdgeInsets.all(15),
            child: Column(

                  children: [
                    (controller.selectedIssue.length > 0 )? Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 25,
                        vertical: 10,
                      ),
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            primary: Colors.purple[700],
                            // padding: EdgeInsets.symmetric(horizontal: 75, vertical: 23),
                          ),

                          child: Text(
                            "Send (${controller.selectedIssue.length})",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                            ),
                          ),
                          onPressed: () {
                            controller.sendIssue();
                          },
                        ),
                      ),
                    ): Container(),
                    Container(
                      child: Text(
                        '$name_issueController',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                      ),
margin: EdgeInsets.all(5),
                      padding: EdgeInsets.only(left: 5),
                    ),
SizedBox(height: 10,),
                    Container(
                      // alignment:Alignment.centerRight,

                      child: Text(
                        '$priceController'+'SP',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                      ),
                      padding: EdgeInsets.only(left:5),margin: EdgeInsets.all(5),
                    ),
                  ],
                ),
          ),
       ], ),
          ),
    );
  }


  Widget ContactItem(
      String name,  String price, bool isSelected, int index) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.green[700],
        child: Icon(
          Icons.person_outline_outlined,
          color: Colors.white,
        ),
      ),
      title: Text(
        name,
        style: TextStyle(
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(price),
      trailing: isSelected
          ? Icon(
        Icons.check_circle,
        color: Colors.green[700],
      )
          : Icon(
        Icons.check_circle_outline,
        color: Colors.grey,
      ),
      onTap: () {
        setState(() {
          controller.issue[index].isSelected = !controller.issue[index].isSelected;
          if (controller.issue[index].isSelected == true) {
            controller.selectedIssue.add(selected_issue(name, price, true));
          } else if (controller.issue[index].isSelected == false) {
            controller.selectedIssue
                .removeWhere((element) => element.name == controller.issue[index].name);
          }
        });
      },
    );
  }
}



import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:project_2/Admin/show_worker/show_worker_controller.dart';
import 'package:http/http.dart' as http;
import '../../constants.dart';
import '../Worker_information_details/Worker_information_details_screen.dart';
import 'is_selected.dart';

class Show_worker extends StatefulWidget{
  String service_name;

  Show_worker(this.service_name);
  @override
  State<StatefulWidget> createState() {
    return _Show_worker(this.service_name);
  }
}
class _Show_worker extends State<Show_worker> {
  String service_name;
   Show_workerController controller = Get.find();
  TextEditingController fnameController = TextEditingController();
  TextEditingController lnameController = TextEditingController();
  TextEditingController statusController = TextEditingController();
  _Show_worker(this.service_name);


  Future<void> getWorkers() async {
    try {
      final response = await http.get(Uri.parse('https://example.com/workers'));
      final responseData = json.decode(response.body) as List<dynamic>;
      List<selected> fetchedWorker = [];
      responseData.forEach((workerData) {
        final selectedWorker = selected(
            workerData['fname'],
            workerData['lname'],
            workerData['status'],
            false
        );
        fetchedWorker.add(selectedWorker);
      });
      setState(() {
        controller.worker = fetchedWorker;
      });
    } catch (error) {
      throw (error);
    }
    @override
    void initState() {
      super.initState();
      getWorkers();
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
      body: SingleChildScrollView(
        child: Container(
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
              SizedBox(height: 20),
              Container(
            child:      Stack(
              children: [
                (controller.selectedWorker.length > 0 && controller.selectedWorker.length <= 3)? Padding(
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
                        "Send (${controller.selectedWorker.length})",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      ),
                      onPressed: () {
                        // print("Delete List Lenght: ${selectedWorker.length}");
                        controller.sendWorkers();
                      },
                    ),
                  ),
                ): Container(),
                Container(

                  color: Colors.white54,
                  margin: EdgeInsets.all(10),
                  height:100,
                  width: MediaQuery.of(context).size.width,
                  child: ElevatedButton(

                    style: ElevatedButton.styleFrom(
                      primary: Color(0x0),
                      padding: EdgeInsets.symmetric(
                          horizontal: 35, vertical: 13),
                      //  textStyle: TextStyle(
                      //      fontSize: 30,
                      //      fontWeight: FontWeight.bold)),
                    ),
                    onPressed: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (BuildContext context) {
                            return Worker_information_details();
                          }));
                    },
                    child: null,
                  ),
                ),
                Container(
                  margin: EdgeInsets.all(15),
                  child: Row(
                    children: [

                            Container(
                              margin: EdgeInsets.all(15),
                              child: Text('$fnameController  '+' $lnameController ',style: TextStyle(
                                  color: Colors.purple,fontSize: 15,fontWeight: FontWeight.bold
                              ),),
                            ),
                      Container(
                        margin: EdgeInsets.all(15),
                        child: Text('$statusController',style: TextStyle(
                            color: Colors.purple,fontSize: 15,fontWeight: FontWeight.bold
                        ),),
                      ),

              ],
            ),
        ),
              ],
            ),
              ),

            ],
          ),
        ),
      ),
    );
  }


  Widget ContactItem(
      String fname, String lname, String status, bool isSelected, int index) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.green[700],
        child: Icon(
          Icons.person_outline_outlined,
          color: Colors.white,
        ),
      ),
      title: Text(
        fname+lname,
        style: TextStyle(
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(status),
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
          controller.worker[index].isSelected = !controller.worker[index].isSelected;
          if (controller.worker[index].isSelected == true) {
            controller.selectedWorker.add(selected(fname,lname, status, true));
          } else if (controller.worker[index].isSelected == false) {
            controller.selectedWorker
                .removeWhere((element) => element.fname+lname == controller.worker[index].fname+lname);
          }
        });
      },
    );
  }
}
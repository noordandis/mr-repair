import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../../constants.dart';
import 'history_controller.dart';

class History_User extends StatefulWidget {
  @override
  _History_User createState() => _History_User();
}

class _History_User extends State<History_User> {
  double rating=0;
  HistoryController controller = Get.put(HistoryController());
  var controller_ServicesName =TextEditingController();
  var controller_price =TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text(
          "History ",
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
              SizedBox(
                height: 10,
              ),
              Container(
                margin: EdgeInsets.all(15),
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(5.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white54,
                    ),
                  ],
                ),
                child: Column(
                  children: [

                        SizedBox(
                          width: 20,
                        ),
                        Container(

                          child: Text(
                            '$controller_ServicesName',
                            style: TextStyle(color: Color(0xFF950774),
                                fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                        ),
                    SizedBox(
                      height: 20,
                    ),
                    Row(
                      verticalDirection: VerticalDirection.up,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [

                        SizedBox(
                          width: 20,
                        ),
                        Container(
                          child: Text(
                            '$controller_price + SP',
                            style: TextStyle(color: Color(0xD2068017),
                                fontSize: 17, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20,
                    ),
                        SizedBox(width: 20,),
                      Column(
                        children:[  buildRating(),
                          Container(
                          color: Colors.purple,
                          child: TextButton(onPressed: () =>showRating(), child: Text('Rating',style: TextStyle(fontSize: 10,
                              fontWeight: FontWeight.bold,color: Colors.white),),

                          ),
                        ),

                        ]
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
  Widget buildRating()=>RatingBar.builder(
      initialRating: rating,
      minRating: 0,
      direction: Axis.horizontal,
      allowHalfRating: true,
      itemCount: 5,
      updateOnDrag: true,
      itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
      itemBuilder: (context, _) => Icon(
        Icons.star,
        color: Colors.amber,
      ),
      onRatingUpdate: (rating)=>setState(() {
        this.rating=rating;
      })
  );
 void showRating()=>showDialog(context: context,
     builder: (context)=>AlertDialog(
       title: Text('Rate this Service'),
       content: Column(
         crossAxisAlignment: CrossAxisAlignment.center,
         mainAxisSize: MainAxisSize.min,
         children: [
           const SizedBox(height: 32,)
         ],
       ),
       actions: [
         TextButton(onPressed:()=>
          controller.submitRating,
         child: Text('Ok'))
       ],
     ),
 );
}

import 'package:flutter/cupertino.dart';
import 'package:image/image.dart' as img;
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../constants.dart';
import 'order_details_controller.dart';
import 'dart:async';
class Order_Details extends StatefulWidget {
  String service_name;

  Order_Details(this.service_name);

  @override
  State<StatefulWidget> createState() {
    return _Order_Details(this.service_name);
  }
}

class _Order_Details extends State<Order_Details> {
  Order_detailsController controller = Get.put(Order_detailsController());
  String service_name;
  final  _formKey = GlobalKey<FormState>();
  _Order_Details(this.service_name);
  File? _imageFile;

  final picker = ImagePicker();

  Future<void> _pickImage() async {
    final pickedFile = await picker.getImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      final bytes = await pickedFile.readAsBytes();
      final image = img.decodeImage(bytes);

      if (image != null) {

        final resizedImage = img.copyResize(image, width: 200, height: 200);

        final resizedFile = File(pickedFile.path.substring(0, pickedFile.path.lastIndexOf('/')) + '/resized_${DateTime.now().millisecondsSinceEpoch}.jpg');
        await resizedFile.writeAsBytes(img.encodeJpg(resizedImage));

        setState(() {
          // Set the _imageFile to the new file
          _imageFile = resizedFile;
        });
      } else {
        print('Failed to decode image.');
      }
    } else {
      print('No image selected.');
    }
  }
  var phone_controller = TextEditingController();
  var address_controller = TextEditingController();
  var description_controller = TextEditingController();
  var image_controller = TextEditingController();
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
        key: _formKey,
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
              SizedBox(
                height: 25,
              ),
              Container(

                padding: EdgeInsets.only(top: 10),
                color: Colors.white10,
                child: TextFormField(

                  decoration: InputDecoration(
                    enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          width: 2,
                          color: Colors.black,
                        ),
                        borderRadius: BorderRadius.circular(10.0)),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.black),
                    ),
                    hintText: "  Phone...",
                    hintStyle: TextStyle(
                        fontSize: 20,
                        color: Colors.black,
                        fontWeight: FontWeight.bold),
                    suffixIcon: Icon(
                      Icons.phone,
                      color: Colors.black45,
                    ),
                  ),
                  controller: phone_controller,

                  validator: (value) {

                    if (value!.isEmpty) {
                      return 'Phone is required';
                    }},
                  onSaved: (value) {
                    phone_controller.text = value!;
                  },
    keyboardType: TextInputType.emailAddress,
                  style: TextStyle(
                      color: Colors.black87, fontWeight: FontWeight.bold),
                ),
              ),

              SizedBox(
                height: 25,
              ),
              Container(
                padding: EdgeInsets.only(top: 10),
                color: Colors.white10,
                child: TextFormField(
                  decoration: InputDecoration(
                    enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          width: 2,
                          color: Colors.black,
                        ),
                        borderRadius: BorderRadius.circular(10.0)),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.black),
                    ),
                    hintText: "  Address...",
                    hintStyle: TextStyle(
                        fontSize: 20,
                        color: Colors.black,
                        fontWeight: FontWeight.bold),
                    suffixIcon: Icon(
                      Icons.home,
                      color: Colors.black45,
                    ),
                  ),
                  controller: address_controller,

                  validator: (value) {

                    if (value!.isEmpty) {
                      return 'address is required';
                    }},
                  onSaved: (value) {
                    address_controller.text = value!;
                  },
                  keyboardType: TextInputType.text,
                  style: TextStyle(
                      color: Colors.black87, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(
                height: 25,
              ),
              Container(
                padding: EdgeInsets.only(top: 10),
                color: Colors.white10,
                child: TextFormField(
                  decoration: InputDecoration(
                    enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          width: 2,
                          color: Colors.black,
                        ),
                        borderRadius: BorderRadius.circular(10.0)),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.black),
                    ),
                    hintText: "  Description...",
                    hintStyle: TextStyle(
                        fontSize: 20,
                        color: Colors.black,
                        fontWeight: FontWeight.bold),
                    suffixIcon: Icon(
                      Icons.description_outlined,
                      color: Colors.black45,
                    ),
                  ),
                  controller: description_controller,
                  validator: (value) {

                    if (value!.isEmpty) {
                      return 'description is required';
                    }},
                  onSaved: (value) {
                    description_controller.text = value!;
                  },
                  keyboardType: TextInputType.text,
                  style: TextStyle(
                      color: Colors.black87, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(
                height: 25,
              ),
              Container(
                child: _imageFile == null
                    ? Text('No image selected.',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.black),)
                    : Image.file(_imageFile!),
              ), SizedBox(
                height: 25,
              ),
        Container(
          child:FloatingActionButton(onPressed:  _pickImage,
            tooltip: 'Pick Image',
            child: Icon(Icons.add_a_photo),
             backgroundColor: Colors.indigo,
          )

    ),
              SizedBox(height: 25,),
              ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      return;
                    }

                    controller.Order_details(phone_controller,address_controller,description_controller,image_controller);
                  },
                  child: Text("Send Order"),
                  style: ElevatedButton.styleFrom(
                    primary: Color(0xFF2D053D),
                    padding: EdgeInsets.symmetric(horizontal: 75, vertical: 23),

                  )),
        ],
          ),
        ),
      ),
    );
  }
}

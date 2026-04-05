import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../constants.dart';
import 'contact_controller.dart';
import 'package:url_launcher/url_launcher.dart';

class Contact extends StatefulWidget {
  @override
  _Contact createState() => _Contact();
}

class _Contact extends State<Contact> {
  ContactController controller = Get.put(ContactController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text(
          "About us",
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
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white10,
                borderRadius: BorderRadius.circular(5.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.white10,
                  ),
                ],
              ),
              margin: EdgeInsets.all(15),
              child: Text(
                ' Mr Repair is the first smartphone \n application licensed in the Syrian\n Arab Republic that provides\n maintenance services '
                'of all kind\n " Air Conditioning and Cooling ,\n Electricity , Sanitary and Plumbing ,\n and more ..." ',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    wordSpacing: 2.5),
              ),
            ),
            SizedBox(
              height: 80,
            ),
            Row(
              children: [
                SizedBox(
                  width: 25,
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Color(0xd813d02c),
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                  padding:
                      EdgeInsets.only(left: 5, right: 15, bottom: 15, top: 1),
                  child: IconButton(
                    icon: Icon(FontAwesomeIcons.whatsapp,
                        size: 50, color: Colors.white),
                    onPressed: () async {
                      final String whatsappUrl = "https://wa.me/qr/GJCSDJTDR6VWP1";
                        if (await canLaunch(whatsappUrl)) {
                      await launch(whatsappUrl);
                      } else {
                      throw 'Could not launch $whatsappUrl';
                      }
                    },

                  ),
                ),
                SizedBox(
                  width: 25,
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                  padding:
                      EdgeInsets.only(left: 0, right: 22, bottom: 15, top: 0),
                  child: IconButton(
                    icon: Icon(
                      FontAwesomeIcons.facebook,
                      size: 55,
                      color: Color(0xff131ee3),
                    ),
                    onPressed: () async {
                      final String facebookUrl = "https://www.facebook.com/";

                      if (await canLaunch(facebookUrl)) {
                        await launch(facebookUrl);
                      } else {
                        throw 'Could not launch $facebookUrl';
                      }
                    },
                  ),
                ),
                SizedBox(
                  width: 25,
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Color(0xFF8D0C0C),
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                  padding:
                      EdgeInsets.only(left: 0, right: 20, bottom: 15, top: 0),
                  child: IconButton(
                    icon: Icon(
                      Icons.email,
                      size: 52,
                      color: Colors.white,
                    ),
                    onPressed: () async {
                      final Uri params = Uri(
                        scheme: 'mailto',
                        path: 'mr_repair@mr_repair-co.com',
                        query: 'subject=Hello%20World&body=Test%20Email',
                      );
                      final String emailUrl = params.toString();

                      if (await canLaunch(emailUrl)) {
                        await launch(emailUrl);
                      } else {
                        throw 'Could not launch $emailUrl';
                      }
                    },
                  ),
                ),
                SizedBox(
                  width: 25,
                ),
                Container(

                  decoration: BoxDecoration(
                    color: Color(0xd80bac1f),
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                  padding:
                      EdgeInsets.only(left: 3, right: 18, bottom: 15, top: 1),
                  child: IconButton(
                    icon: Icon(
                      Icons.call,
                      size: 50,
                      color: Colors.white,
                    ),
                    onPressed: ()  async {
                      final String phoneUrl = "tel:+963936829018";

                      if (await canLaunch(phoneUrl)) {
                        await launch(phoneUrl);
                      } else {
                        throw 'Could not launch $phoneUrl';
                      }

                    },
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
// _launchWhatsapp() async {
//   var whatsapp = "+963936829018";
//   var whatsappAndroid =Uri.parse("whatsapp://send?phone=$whatsapp&text=hello");
//   if (
//   await canLaunchUrl(whatsappAndroid)) {
//     await launchUrl(whatsappAndroid);
//   } else {
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(
//         content: Text("WhatsApp is not installed on the device"),
//       ),
//     );
//   }
// }
}

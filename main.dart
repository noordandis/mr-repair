import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:project_2/Admin/Add/Add_worker.dart';
import 'package:project_2/Admin/Add/Choose_add.dart';
import 'package:project_2/Admin/choose_worker/choose_worker_screen.dart';
import 'package:project_2/Admin/history_admin/history_admin_details.dart';
import 'package:project_2/Admin/history_admin/history_admin_screen.dart';
import 'package:project_2/Admin/show_issues/show_issue_screen.dart';
import 'package:project_2/Admin/show_worker/show_worker.dart';
import 'package:project_2/Rigester/verification_screen.dart';
import 'Admin/Add/Add_admin.dart';
import 'Admin/Add/add_issues with price.dart';
import 'Admin/Issues/issues_screen.dart';
import 'Admin/Issues_edit/issues_edit_screen.dart';
import 'Admin/Worker_information_details/Worker_information_details_screen.dart';
import 'Admin/home_admin/home_admin.dart';
import 'Admin/home_admin/home_admin_screen.dart';
import 'Admin/my_profile_admin/profile_screen_admin.dart';
import 'Admin/request_details/request_details_screen.dart';
import 'Rigester/register_screen.dart';
import 'User/Contact/contact_screen.dart';
import 'User/History_user/History_screen.dart';
import 'User/Order_details/Order_details_screen.dart';
import 'User/current_history/current_history_screen.dart';
import 'User/home_user/Home_User_screen.dart';
import 'User/home_user/home_user.dart';
import 'User/my_profile_user/profile_screen.dart';
import 'Worker/Issues_worker/issues_worker_screen.dart';
import 'Worker/bill/bill_screen.dart';
import 'Worker/home_worker/home_worker.dart';
import 'Worker/home_worker/home_worker_screen.dart';
import 'Worker/my_profile_worker/profile_screen.dart';
import 'getx_binding/Add_issues....._binding.dart';
import 'getx_binding/Add_worker_binding.dart';
import 'getx_binding/Choose_Worker_admin_binding.dart';
import 'getx_binding/History_User_binding.dart';
import 'getx_binding/Home_User_binding.dart';
import 'getx_binding/Home_admin_binding.dart';
import 'getx_binding/Home_u_binding.dart';
import 'getx_binding/Home_worker_binding.dart';
import 'getx_binding/Home_worker_screen_binding.dart';
import 'getx_binding/Issues_edit_binding.dart';
import 'getx_binding/Issues_worker_binding.dart';
import 'getx_binding/Request_details_binding.dart';
import 'getx_binding/Worker_information_details_binding.dart';
import 'getx_binding/add_admin_binding.dart';
import 'getx_binding/biil_binding.dart';
import 'getx_binding/choose_add_binding.dart';
import 'getx_binding/contact_binding.dart';
import 'getx_binding/current_user_binding.dart';
import 'getx_binding/history_admin_binding.dart';
import 'getx_binding/history_admin_d_binding.dart';
import 'getx_binding/home_screen_admin_binding.dart';
import 'getx_binding/issues_binding.dart';
import 'getx_binding/login_binding.dart';
import 'getx_binding/order_details_binding.dart';
import 'getx_binding/profile_a_binding.dart';
import 'getx_binding/profile_user_binding.dart';
import 'getx_binding/profileworker_binding.dart';
import 'getx_binding/register_binding.dart';
import 'getx_binding/show_issues_binding.dart';
import 'getx_binding/show_worker_binding.dart';
import 'login/login_view.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FutureBuilder<int>(
          future: Future.delayed(Duration(seconds: 1), () => 2),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Container(
                child: Center(
                  child: CircularProgressIndicator(),
                ),
              );
            } else if (snapshot.hasData) {

              return GetMaterialApp(
                debugShowCheckedModeBanner: false,
                initialRoute: '/Home_Worker',
                getPages: [

                  GetPage(
                      name: '/Login',
                      page: () => Login_Screen(),
                      binding: LoginBinding()),
                  //user
                  GetPage(
                      name: '/Rigester',
                      page: () => Register_Screen(),
                      binding: RegisterBinding()),
                  GetPage(
                      name: '/verification',
                      page: () => verification_Screen(),
                      binding: RegisterBinding()),
                  GetPage(
                      name: '/Home_User',
                      page: () => Home_User(),
                      binding: Home_UBinding()),
                  GetPage(
                      name: '/Home_User_screen',
                      page: () => Home_User_screen(),
                      binding: Home_UserBinding()),
                  GetPage(
                      name: '/Order_details',
                      page: () => Order_Details(''),
                      binding: Order_detailsBinding()),
                  GetPage(
                      name: '/Profile_User',
                      page: () => Profile_u(),
                      binding: Profile_userBinding()),
                  GetPage(
                      name: '/Contact',
                      page: () => Contact(),
                      binding: ContactBinding()),
                  GetPage(
                      name: '/History_User',
                      page: () => History_User(),
                      binding: History_userBinding()),
                  GetPage(
                      name: '/current_request',
                      page: () => History_c(),
                      binding: Current_user_Binding()),
                  //admin
                  GetPage(
                      name: '/Home_admin',
                      page: () => Home_Admin(),
                      binding: Home_AdminBinding()),
                  GetPage(
                      name: '/Home_admin_screen',
                      page: () => Home_Admin_screen(),
                      binding: Home_Admin_screenBinding()),
                  GetPage(
                      name: '/Profile_worker',
                      page: () => Profile_a(),
                      binding: Profile_adminbinding()),
                  GetPage(
                      name: '/choose_worker_Admin',
                      page: () => Choose_Worker_Admin(),
                      binding: Choose_Worker_Admin_Binding()),
                  GetPage(
                      name: '/Choose_Add',
                      page: () => Choose_Add(),
                      binding: Choose_addBinding()),
                  GetPage(
                      name: '/Add_Admin',
                      page: () => Add_Admin(),
                      binding: Add_AdminBinding()),
                  GetPage(
                      name: '/Add_worker',
                      page: () => Add_Worker(),
                      binding: Add_workerBinding()),
                  GetPage(
                      name: '/Add_issues',
                      page: () => Add_issues(),
                      binding: Add_issues_priceBinding()),
                  GetPage(
                      name: '/show_worker',
                      page: () => Show_worker(''),
                      binding: Show_worker_Binding()),
                  GetPage(
                      name: '/History_Admin',
                      page: () => History_Admin(),
                      binding: History_admin_Binding()),
                  GetPage(
                      name: '/History_Admin',
                      page: () => History_Admin_d(),
                      binding: History_admin_d_Binding()),
                  GetPage(
                      name: '/request_details',
                      page: () => Request_details(),
                      binding: Request_details_Binding()),
                  GetPage(
                      name: '/Worker_information_details',
                      page: () => Worker_information_details(),
                      binding: Worker_information_details_Binding()),
                  GetPage(
                      name: '/show_issues',
                      page: () => Show_Issues(),
                      binding: Show_Issues_Binding()),
                  GetPage(
                      name: '/issues',
                      page: () => Issues(''),
                      binding: Issues_Binding()),
                  GetPage(
                      name: '/issues_edit',
                      page: () => Issues_edit(),
                      binding: Issues_edit_Binding()),
                  //worker
                  GetPage(
                      name: '/Profile_worker',
                      page: () => Profile_w(),
                      binding: Profile_workerBinding()),
                  GetPage(
                      name: '/Home_Worker',
                      page: () => Home_Worker(),
                      binding: Home_worker_Binding()),
                  GetPage(
                      name: '/Home_Worker_screen',
                      page: () => Home_worker_screen(),
                      binding: Home_worker_screen_Binding()),

                  GetPage(
                      name: '/issues_worker',
                      page: () => Issues_worker(''),
                      binding: Issues_worker_Binding()),
                  GetPage(
                      name: '/bill',
                      page: () => Bill(),
                      binding: Bill_Binding()),

                ],
              );
            } else {
              return Container(
                child: Center(child: Text("Error")),
              );
            }
          }),
    );
  }
}

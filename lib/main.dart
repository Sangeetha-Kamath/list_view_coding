import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:list_view_coding/app_routes.dart';
import 'package:list_view_coding/service/dio_service.dart';

import 'home/home_screen.dart';

void main() {
  DioService().init();
 
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
  //   return GetMaterialApp(
  //     title: 'Flutter Demo',
  //     getPages: AppRoutes.pages,
  //     theme: ThemeData(
     
  //       colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
  //     ),
  //     initialRoute: AppRoutes.homeScreen,
  //   );
  // }

  return MaterialApp.router(
    routerConfig: AppRoutes.pages,
    title: "Flutter Demo",
    theme: ThemeData(
     colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),

    ),


  );
}

}
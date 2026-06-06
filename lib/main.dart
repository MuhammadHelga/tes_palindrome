import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tes/routes/app_pages.dart';
import 'package:tes/routes/app_routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: AppRoutes.firstScreen,
      getPages: AppPages.pages,
    );
  }
}

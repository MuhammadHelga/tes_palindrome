import 'package:get/get.dart';
import 'package:tes/controllers/first_screen_controller.dart';
import 'package:tes/controllers/second_screen_controller.dart';
import 'package:tes/controllers/third_screen_controller.dart';
import 'package:tes/routes/app_routes.dart';
import 'package:tes/views/first_screen.dart';
import 'package:tes/views/second_screen.dart';
import 'package:tes/views/third_screen.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.firstScreen,
      page: () => const FirstScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut<FirstScreenController>(() => FirstScreenController());
      }),
    ),
    GetPage(
      name: AppRoutes.secondScreen,
      page: () => const SecondScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut<SecondScreenController>(() => SecondScreenController());
      }),
    ),
    GetPage(
      name: AppRoutes.thirdScreen,
      page: () => const ThirdScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ThirdScreenController>(() => ThirdScreenController());
      }),
    ),
  ];
}
import 'package:get/get.dart';
import 'package:tes/models/user_model.dart';
import 'package:tes/routes/app_routes.dart';

class SecondScreenController extends GetxController {
  final RxString selectedUserName = 'Selected User Name'.obs;
  late String userName;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map<String, dynamic>?;
    userName = args?['name'] ?? 'user';
  }

  void setSelectedUserName(UserModel user) {
    selectedUserName.value = user.fullName;
  }

  void goToThirdScreen() {
    Get.toNamed(AppRoutes.thirdScreen);
  }
}

import 'dart:convert';
import 'package:get/get.dart';
import 'package:tes/models/user_model.dart';
import 'package:http/http.dart' as http;
import 'package:tes/controllers/second_screen_controller.dart';

class ThirdScreenController extends GetxController {
  final RxList<UserModel> userList = <UserModel>[].obs;
  final RxBool isLoading = false.obs;

  int _currentPage = 1;
  static const int _perPage = 10;

  static const String _apiKey = 'free_user_3EiZoE6BiMLPwRGO772jQ4dP1Fv';

  @override
  void onInit() {
    super.onInit();
    getUserList();
  }

  Future<void> getUserList() async {
    try {
      final uri = Uri.parse(
        'https://reqres.in/api/users?page=$_currentPage&per_page=$_perPage',
      );

      final response = await http.get(
        uri,
        headers: {'X-Api-Key': _apiKey, 'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List<dynamic> userList = data['data'];
        this.userList.addAll(userList.map((e) => UserModel.fromJson(e)));
      }
    } catch (e) {}
  }

  void selectUser(UserModel user) {
    if (Get.isRegistered<SecondScreenController>()) {
      Get.find<SecondScreenController>().setSelectedUserName(user);
    }
    Get.back();
  }
}

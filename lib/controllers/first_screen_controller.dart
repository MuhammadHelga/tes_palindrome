import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tes/routes/app_routes.dart';

class FirstScreenController extends GetxController {
  final nameController = TextEditingController();
  final palindromeController = TextEditingController();

  void setName(String name) {
    nameController.text = name;
  }

  void checkPalindrome() {
    String text = palindromeController.text.trim();
    if (text.isNotEmpty) {
      String reversedText = text.split('').reversed.join('');
      _showPalindromeDialog(text == reversedText);
    }
    if (text.isEmpty) {
      Get.snackbar(
        'Failed',
        'Mohon isi dulu',
        colorText: Colors.white,
        backgroundColor: Colors.red,
      );
    }
  }

  void _showPalindromeDialog(bool isPalindrome) {
    Get.dialog(
      AlertDialog(
        backgroundColor: isPalindrome ? Colors.green : Colors.red,
        content: Text(
          isPalindrome
              ? '${palindromeController.text} isPalindrome'
              : '${palindromeController.text} not Palindrome',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Get.back();
            },
            child: Text('OK', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void goToSecondScreen() {
    final name = nameController.text.trim();
    if (name.isEmpty) {
      Get.snackbar(
        'Failed',
        'Mohon isi dulu',
        colorText: Colors.white,
        backgroundColor: Colors.red,
      );
    } else {
      Get.toNamed(AppRoutes.secondScreen, arguments: {'name': name});
    }
  }
}

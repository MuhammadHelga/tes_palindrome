import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tes/controllers/first_screen_controller.dart';
import 'package:tes/widgets/button_widget.dart';
import 'package:tes/widgets/text_field.dart';

class FirstScreen extends GetView<FirstScreenController> {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextFieldWidget(
                  controller: controller.nameController,
                  hintText: 'Name',
                ),
                const SizedBox(height: 20),
                TextFieldWidget(
                  controller: controller.palindromeController,
                  hintText: 'Palindrome',
                ),
                SizedBox(height: height * 0.05),
                ButtonWidget(
                  label: 'CHECK',
                  onPressed: () {
                    controller.checkPalindrome();
                  },
                ),
                SizedBox(height: 20),
                ButtonWidget(
                  label: 'NEXT',
                  onPressed: () {
                    controller.goToSecondScreen();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

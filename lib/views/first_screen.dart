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
    double width = MediaQuery.of(context).size.width;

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
                Container(
                  width: width * 0.3,
                  height: width * 0.3,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(alpha: 0.5),
                    border: Border.all(
                      color: Colors.black.withValues(alpha: 0.1),
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    Icons.person_add_alt_1_rounded,
                    size: width * 0.12,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: height * 0.05),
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

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tes/controllers/second_screen_controller.dart';
import 'package:tes/widgets/app_bar_widget.dart';
import 'package:tes/widgets/button_widget.dart';

class SecondScreen extends GetView<SecondScreenController> {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(height * 0.05),
        child: AppBarWidget(title: 'Second Screen'),
      ),
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.all(width * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Welcome', style: TextStyle(fontSize: width * 0.03)),
              Text(
                controller.userName,
                style: TextStyle(
                  fontSize: width * 0.05,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Expanded(
                child: Center(
                  child: Obx(
                    () => Text(
                      controller.selectedUserName.value,
                      style: TextStyle(
                        fontSize: width * 0.06,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              ButtonWidget(
                label: 'Choose a User',
                onPressed: () {
                  controller.goToThirdScreen();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

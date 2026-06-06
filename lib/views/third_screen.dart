import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tes/controllers/third_screen_controller.dart';
import 'package:tes/models/user_model.dart';
import 'package:tes/widgets/app_bar_widget.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ThirdScreen extends GetView<ThirdScreenController> {
  const ThirdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(height * 0.05),
        child: AppBarWidget(title: 'Third Screen'),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFF2B637B)),
          );
        }

        if (controller.userList.isEmpty) {
          return const Center(child: Text('No users found'));
        }

        return ListView.builder(
          itemCount: controller.userList.length,
          itemBuilder: (context, index) {
            final user = controller.userList[index];
            return _UserList(
              user: user,
              onTap: () => controller.selectUser(user),
            );
          },
        );
      }),
    );
  }
}

class _UserList extends StatelessWidget {
  final UserModel user;
  final VoidCallback onTap;

  const _UserList({super.key, required this.user, required this.onTap});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.05,
          vertical: height * 0.01,
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: CachedNetworkImage(
                imageUrl: user.avatar,
                height: 56,
                width: 56,
                fit: BoxFit.cover,
                placeholder: (context, url) {
                  return Container(
                    height: 56,
                    width: 56,
                    color: Colors.grey[300],
                    child: const Icon(
                      Icons.person,
                      color: Colors.grey,
                      size: 30,
                    ),
                  );
                },
                errorWidget: (context, url, error) {
                  return Container(
                    height: 56,
                    width: 56,
                    color: Colors.grey[300],
                    child: const Icon(
                      Icons.person,
                      color: Colors.grey,
                      size: 30,
                    ),
                  );
                },
              ),
            ),
            SizedBox(width: width * 0.03),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    user.fullName,
                    style: TextStyle(
                      fontSize: width * 0.04,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2B637B),
                    ),
                  ),
                  Text(
                    user.email,
                    style: TextStyle(
                      fontSize: width * 0.03,
                      color: Colors.black.withValues(alpha: 0.2),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

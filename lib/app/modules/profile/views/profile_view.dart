import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Profile',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.edit),
            onPressed: () {controller.editProfile();},
          ),
        ],
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 32),
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                Obx(() => CircleAvatar(
                  radius: 60,
                  backgroundImage: controller.avatar.value.isNotEmpty
                  ? AssetImage(controller.avatar.value)
                  : AssetImage('assets/images/profile.png'),
                )),
                Positioned(
                  bottom: 0,
                  right: 4,
                  child: InkWell(
                    onTap: controller.selectImage,
                    child: CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.camera_alt),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Obx(() => Text(
              controller.name.value,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            )),
            const SizedBox(height: 16),
            Obx(() => Text(
              controller.email.value,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            )),
            const SizedBox(height: 32),
            ListTile(
              leading: Icon(Icons.notifications),
              title: const Text(
                'Notifications',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
              onTap: controller.viewNotification,
            ),
            const Divider(),
            ListTile(
              leading: IconButton(
                icon: Icon(Icons.logout),
                color: Colors.red,
                onPressed: controller.logout,
              ),
              title: Text( 
                'Logout',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
              onTap: controller.logout,
            ),
          ],
        ),
      ),
    );
  }
}

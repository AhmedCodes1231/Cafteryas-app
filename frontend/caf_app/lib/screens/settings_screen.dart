import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(title: const Text("الإعدادات")),
      body: ListView(
        children: [
          ListTile(
            title: const Text("المستخدم الحالي"),
            subtitle: Obx(() => Text(authController.currentUser.value?.email ?? "غير مسجل")),
          ),
          ListTile(
            title: const Text("تسجيل الخروج"),
            trailing: const Icon(Icons.logout),
            onTap: () => authController.logout(),
          ),
        ],
      ),
    );
  }
}

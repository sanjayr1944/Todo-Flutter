import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../../core/constants/app_colors.dart';

class PatientDashboard extends GetView<AuthController> {
  const PatientDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Patient Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => controller.logout(),
          )
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(() => Text(
              'Welcome, ${controller.currentUser.value?.name ?? "User"}',
              style: Theme.of(context).textTheme.headlineMedium,
            )),
            const SizedBox(height: 20),
            const Text('Here you can search for doctors and book appointments.'),
            // Implement Search, Doctor List, etc.
          ],
        ),
      ),
    );
  }
}

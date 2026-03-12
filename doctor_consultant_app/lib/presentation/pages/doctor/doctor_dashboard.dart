import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../../core/constants/app_colors.dart';

class DoctorDashboard extends GetView<AuthController> {
  const DoctorDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Doctor Dashboard'),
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
              'Dr. ${controller.currentUser.value?.name ?? "Doctor"}',
              style: Theme.of(context).textTheme.headlineMedium,
            )),
            const SizedBox(height: 20),
            const Text('Manage slots and view appointments.'),
            // Implement toggle availability, manage slots
          ],
        ),
      ),
    );
  }
}

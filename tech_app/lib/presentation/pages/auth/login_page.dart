import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../controllers/auth/auth_controller.dart';
import '../../../core/utils/validators.dart';

class LoginPage extends GetView<AuthController> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 50.h),
                Icon(
                  Icons.person_outline,
                  size: 100.w,
                  color: Theme.of(context).primaryColor,
                ),
                SizedBox(height: 30.h),
                Text(
                  'Welcome Back!',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 10.h),
                Text(
                  'Please enter your details to continue',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.grey,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 40.h),
                
                // Name Field
                TextFormField(
                  controller: controller.nameController,
                  validator: Validators.validateName,
                  decoration: const InputDecoration(
                    labelText: 'Full Name',
                    prefixIcon: Icon(Icons.person),
                  ),
                ),
                SizedBox(height: 20.h),
                
                // Phone Field
                TextFormField(
                  controller: controller.phoneController,
                  keyboardType: TextInputType.phone,
                  validator: Validators.validatePhone,
                  decoration: const InputDecoration(
                    labelText: 'Phone Number (e.g. +16505551234)',
                    prefixIcon: Icon(Icons.phone),
                  ),
                ),
                SizedBox(height: 40.h),
                
                Obx(() => controller.isLoading.value
                    ? const Center(child: CircularProgressIndicator())
                    : ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(double.infinity, 50.h),
                        ),
                        onPressed: controller.sendOtp,
                        child: Text(
                          'Send OTP',
                          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
                        ),
                      )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

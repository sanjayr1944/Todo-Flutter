import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../../domain/usecases/send_otp_usecase.dart';
import '../../../domain/usecases/verify_otp_usecase.dart';
import '../../../core/routes/app_routes.dart';

class AuthController extends GetxController {
  final SendOtpUseCase _sendOtpUseCase;
  final VerifyOtpUseCase _verifyOtpUseCase;

  AuthController(this._sendOtpUseCase, this._verifyOtpUseCase);

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final otpController = TextEditingController();
  
  final formKey = GlobalKey<FormState>();

  var isLoading = false.obs;
  var verificationId = ''.obs;

  @override
  void onClose() {
    nameController.dispose();
    phoneController.dispose();
    otpController.dispose();
    super.onClose();
  }

  void sendOtp() async {
    if (!formKey.currentState!.validate()) return;
    
    isLoading.value = true;
    
    // In a real app, ensure phone number format e.g. +1...
    String phone = phoneController.text.trim();
    if (!phone.startsWith('+')) {
      phone = '+$phone'; // Assuming default country code if missing
    }

    try {
      await _sendOtpUseCase.execute(
        phoneNumber: phone,
        codeSent: (String verId) {
          verificationId.value = verId;
          isLoading.value = false;
          Get.toNamed(AppRoutes.otp);
        },
        verificationFailed: (Exception e) {
          isLoading.value = false;
          Get.snackbar('Error', e.toString(),
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: Colors.redAccent,
              colorText: Colors.white);
        },
      );
    } catch (e) {
      isLoading.value = false;
      Get.snackbar('Error', 'Failed to send OTP: $e',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
          colorText: Colors.white);
    }
  }

  void verifyOtp() async {
    if (otpController.text.trim().isEmpty || otpController.text.length < 6) {
      Get.snackbar('Error', 'Please enter a valid 6-digit OTP',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
          colorText: Colors.white);
      return;
    }

    isLoading.value = true;

    try {
      await _verifyOtpUseCase.execute(
        verificationId: verificationId.value,
        smsCode: otpController.text.trim(),
        name: nameController.text.trim(),
        phoneNumber: phoneController.text.trim(),
      );
      
      isLoading.value = false;
      Get.offAllNamed(AppRoutes.home);
      
    } catch (e) {
      isLoading.value = false;
      Get.snackbar('Verification Failed', e.toString(),
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
          colorText: Colors.white);
    }
  }
}

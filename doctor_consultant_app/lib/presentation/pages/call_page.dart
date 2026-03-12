import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import '../controllers/auth_controller.dart';

class CallPage extends StatelessWidget {
  const CallPage({super.key});

  @override
  Widget build(BuildContext context) {
    // In a real app, generate from backend
    final String callID = Get.arguments?['callID'] ?? 'test_call_id';
    final user = Get.find<AuthController>().currentUser.value;

    return SafeArea(
      child: ZegoUIKitPrebuiltCall(
        appID: 0, // TODO: Insert Zego App ID
        appSign: 'INSERT_APP_SIGN', // TODO: Insert Zego App Sign
        userID: user?.id ?? 'user_${DateTime.now().millisecondsSinceEpoch}',
        userName: user?.name ?? 'User Name',
        callID: callID,
        config: ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall(),
      ),
    );
  }
}

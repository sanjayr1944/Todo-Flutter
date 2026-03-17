abstract class AuthRepository {
  Future<void> sendOtp({
    required String phoneNumber,
    required Function(String verificationId) codeSent,
    required Function(Exception e) verificationFailed,
  });

  Future<void> verifyOtp({
    required String verificationId,
    required String smsCode,
    required String name,
    required String phoneNumber,
  });
}

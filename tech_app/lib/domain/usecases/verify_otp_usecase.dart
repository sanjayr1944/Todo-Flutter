import '../repositories/auth_repository.dart';

class VerifyOtpUseCase {
  final AuthRepository repository;

  VerifyOtpUseCase(this.repository);

  Future<void> execute({
    required String verificationId,
    required String smsCode,
    required String name,
    required String phoneNumber,
  }) {
    return repository.verifyOtp(
      verificationId: verificationId,
      smsCode: smsCode,
      name: name,
      phoneNumber: phoneNumber,
    );
  }
}

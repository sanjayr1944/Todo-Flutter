import '../repositories/auth_repository.dart';

class SendOtpUseCase {
  final AuthRepository repository;

  SendOtpUseCase(this.repository);

  Future<void> execute({
    required String phoneNumber,
    required Function(String verificationId) codeSent,
    required Function(Exception e) verificationFailed,
  }) {
    return repository.sendOtp(
      phoneNumber: phoneNumber,
      codeSent: codeSent,
      verificationFailed: verificationFailed,
    );
  }
}

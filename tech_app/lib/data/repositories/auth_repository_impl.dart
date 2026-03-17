import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<void> sendOtp({
    required String phoneNumber,
    required Function(String verificationId) codeSent,
    required Function(Exception e) verificationFailed,
  }) {
    return remoteDataSource.sendOtp(
      phoneNumber: phoneNumber,
      codeSent: codeSent,
      verificationFailed: verificationFailed,
    );
  }

  @override
  Future<void> verifyOtp({
    required String verificationId,
    required String smsCode,
    required String name,
    required String phoneNumber,
  }) {
    return remoteDataSource.verifyOtp(
      verificationId: verificationId,
      smsCode: smsCode,
      name: name,
      phoneNumber: phoneNumber,
    );
  }
}

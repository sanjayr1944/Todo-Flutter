import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity?> signIn(String email, String password);
  Future<UserEntity?> register(String name, String email, String password, String role);
  Future<void> signOut();
  Future<UserEntity?> getCurrentUser();
  Future<void> updateFcmToken(String userId, String token);
}

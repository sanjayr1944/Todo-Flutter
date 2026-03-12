import '../entities/user_entity.dart';

abstract class UserRepository {
  Future<UserEntity?> getUserById(String uid);
  Future<List<UserEntity>> getAllUsers(); // admin
  Future<void> updateUserStatus(String uid, bool approved, bool blocked); // admin
}

import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/repositories/user_repository.dart';
import '../../domain/entities/user_entity.dart';
import '../models/user_model.dart';
import '../../core/constants/app_constants.dart';

class UserRepositoryImpl implements UserRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<UserEntity?> getUserById(String uid) async {
    final doc = await _firestore.collection(AppConstants.usersCollection).doc(uid).get();
    if (doc.exists) {
      return UserModel.fromJson(doc.data()!, doc.id);
    }
    return null;
  }

  @override
  Future<List<UserEntity>> getAllUsers() async {
    final snapshot = await _firestore.collection(AppConstants.usersCollection).get();
    return snapshot.docs.map((doc) => UserModel.fromJson(doc.data(), doc.id)).toList();
  }

  @override
  Future<void> updateUserStatus(String uid, bool approved, bool blocked) async {
    await _firestore.collection(AppConstants.usersCollection).doc(uid).update({
      'approved': approved,
      'blocked': blocked,
    });
  }
}

import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/entities/user_entity.dart';
import '../models/user_model.dart';
import '../../core/constants/app_constants.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<UserEntity?> signIn(String email, String password) async {
    final userCredential = await _auth.signInWithEmailAndPassword(email: email, password: password);
    if (userCredential.user != null) {
      final doc = await _firestore.collection(AppConstants.usersCollection).doc(userCredential.user!.uid).get();
      if (doc.exists) {
        return UserModel.fromJson(doc.data()!, doc.id);
      }
    }
    return null;
  }

  @override
  Future<UserEntity?> register(String name, String email, String password, String role) async {
    final userCredential = await _auth.createUserWithEmailAndPassword(email: email, password: password);
    if (userCredential.user != null) {
      final uid = userCredential.user!.uid;
      final isDoctor = role == AppConstants.roleDoctor;
      final userModel = UserModel(
        id: uid,
        name: name,
        email: email,
        role: role,
        approved: !isDoctor, // Doctors need admin approval
        blocked: false,
        createdAt: DateTime.now(),
      );

      await _firestore.collection(AppConstants.usersCollection).doc(uid).set(userModel.toJson());
      return userModel;
    }
    return null;
  }

  @override
  Future<void> signOut() async {
    await _auth.signOut();
  }

  @override
  Future<UserEntity?> getCurrentUser() async {
    final currentUser = _auth.currentUser;
    if (currentUser != null) {
      final doc = await _firestore.collection(AppConstants.usersCollection).doc(currentUser.uid).get();
      if (doc.exists) {
        return UserModel.fromJson(doc.data()!, doc.id);
      }
    }
    return null;
  }

  @override
  Future<void> updateFcmToken(String userId, String token) async {
    await _firestore.collection(AppConstants.usersCollection).doc(userId).update({
      'fcmToken': token,
    });
  }
}

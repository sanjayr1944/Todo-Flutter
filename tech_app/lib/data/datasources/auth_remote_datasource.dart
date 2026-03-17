import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class AuthRemoteDataSource {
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

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firestore;
  final SharedPreferences sharedPreferences;

  AuthRemoteDataSourceImpl({
    required this.firebaseAuth,
    required this.firestore,
    required this.sharedPreferences,
  });

  @override
  Future<void> sendOtp({
    required String phoneNumber,
    required Function(String verificationId) codeSent,
    required Function(Exception e) verificationFailed,
  }) async {
    try {
      await firebaseAuth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) {},
        verificationFailed: (FirebaseAuthException e) {
          verificationFailed(Exception(e.message ?? 'Verification failed'));
        },
        codeSent: (String verificationId, int? resendToken) {
          codeSent(verificationId);
        },
        codeAutoRetrievalTimeout: (String verificationId) {},
      );
    } catch (e) {
      verificationFailed(Exception('Failed to send OTP: $e'));
    }
  }

  @override
  Future<void> verifyOtp({
    required String verificationId,
    required String smsCode,
    required String name,
    required String phoneNumber,
  }) async {
    try {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: smsCode,
      );

      final UserCredential userCredential = await firebaseAuth.signInWithCredential(credential);
      final User? user = userCredential.user;

      if (user != null) {
        // Save to Firestore
        await firestore.collection('users').doc(user.uid).set({
          'uid': user.uid,
          'name': name,
          'phoneNumber': phoneNumber,
          'createdAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));

        // Save session
        await sharedPreferences.setString('userId', user.uid);
        await sharedPreferences.setString('userName', name);
      } else {
        throw Exception('User authentication failed');
      }
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message ?? 'OTP Verification failed');
    } catch (e) {
      throw Exception('Failed to verify OTP: $e');
    }
  }
}

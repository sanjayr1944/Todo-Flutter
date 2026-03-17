import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/usecases/send_otp_usecase.dart';
import '../../domain/usecases/verify_otp_usecase.dart';
import '../../presentation/controllers/auth/auth_controller.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(() {
      // Setup dependencies manually or using Get.put in a real DI file
      final authRemoteDataSource = AuthRemoteDataSourceImpl(
        firebaseAuth: FirebaseAuth.instance,
        firestore: FirebaseFirestore.instance,
        // Since SharedPreferences.getInstance is async, ideally we wrap this in a service that is initialized before app starts
        sharedPreferences: Get.find<SharedPreferences>(), 
      );
      final authRepository = AuthRepositoryImpl(remoteDataSource: authRemoteDataSource);
      
      return AuthController(
        SendOtpUseCase(authRepository),
        VerifyOtpUseCase(authRepository),
      );
    });
  }
}

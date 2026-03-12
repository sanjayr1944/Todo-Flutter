import 'package:get/get.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/user_repository.dart';
import '../../domain/repositories/doctor_repository.dart';
import '../../domain/repositories/booking_repository.dart';
import '../../domain/repositories/chat_repository.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/user_repository_impl.dart';
import '../../data/repositories/doctor_repository_impl.dart';
import '../../data/repositories/booking_repository_impl.dart';
import '../../data/repositories/chat_repository_impl.dart';
import '../controllers/auth_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Repositories
    Get.lazyPut<AuthRepository>(() => AuthRepositoryImpl(), fenix: true);
    Get.lazyPut<UserRepository>(() => UserRepositoryImpl(), fenix: true);
    Get.lazyPut<DoctorRepository>(() => DoctorRepositoryImpl(), fenix: true);
    Get.lazyPut<BookingRepository>(() => BookingRepositoryImpl(), fenix: true);
    Get.lazyPut<ChatRepository>(() => ChatRepositoryImpl(), fenix: true);

    // Controllers
    Get.put<AuthController>(AuthController(Get.find<AuthRepository>()), permanent: true);
  }
}

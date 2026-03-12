import 'package:get/get.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/entities/user_entity.dart';
import '../../core/constants/app_routes.dart';
import '../../core/utils/ui_helpers.dart';

class AuthController extends GetxController {
  final AuthRepository _authRepository;

  AuthController(this._authRepository);

  final Rx<UserEntity?> currentUser = Rx<UserEntity?>(null);
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    checkAuthStatus();
  }

  Future<void> checkAuthStatus() async {
    isLoading.value = true;
    try {
      final user = await _authRepository.getCurrentUser();
      currentUser.value = user;
      _navigateBasedOnRole();
    } catch (e) {
      Get.offAllNamed(AppRoutes.login);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> login(String email, String password) async {
    isLoading.value = true;
    UiHelpers.showLoadingDialog();
    try {
      final user = await _authRepository.signIn(email, password);
      UiHelpers.hideLoadingDialog();
      if (user != null) {
        currentUser.value = user;
        _navigateBasedOnRole();
      } else {
        UiHelpers.showSnackBar('Error', 'Invalid credentials or user not found.', isError: true);
      }
    } catch (e) {
      UiHelpers.hideLoadingDialog();
      UiHelpers.showSnackBar('Login Failed', e.toString(), isError: true);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> register(String name, String email, String password, String role) async {
    isLoading.value = true;
    UiHelpers.showLoadingDialog();
    try {
      final user = await _authRepository.register(name, email, password, role);
      UiHelpers.hideLoadingDialog();
      if (user != null) {
        if (role == 'doctor') {
          UiHelpers.showSnackBar('Success', 'Registered successfully. Please wait for admin approval.');
          Get.offAllNamed(AppRoutes.login);
        } else {
          currentUser.value = user;
          _navigateBasedOnRole();
        }
      }
    } catch (e) {
      UiHelpers.hideLoadingDialog();
      UiHelpers.showSnackBar('Registration Failed', e.toString(), isError: true);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    await _authRepository.signOut();
    currentUser.value = null;
    Get.offAllNamed(AppRoutes.login);
  }

  void _navigateBasedOnRole() {
    if (currentUser.value == null) {
      Get.offAllNamed(AppRoutes.login);
      return;
    }

    final user = currentUser.value!;
    
    if (user.blocked) {
      UiHelpers.showSnackBar('Blocked', 'Your account has been blocked.', isError: true);
      logout();
      return;
    }

    if (user.isDoctor && !user.approved) {
      UiHelpers.showSnackBar('Pending Approval', 'Your doctor account is pending admin approval.');
      logout();
      return;
    }

    if (user.isAdmin) {
      Get.offAllNamed(AppRoutes.adminDashboard);
    } else if (user.isDoctor) {
      Get.offAllNamed(AppRoutes.doctorDashboard);
    } else {
      Get.offAllNamed(AppRoutes.patientDashboard);
    }
  }
}

import 'package:doctor_consultant_app/firebase_options.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/theme/app_theme.dart';
import 'core/constants/app_routes.dart';
import 'presentation/bindings/initial_binding.dart';
import 'presentation/pages/splash_page.dart';
import 'presentation/pages/auth/login_page.dart';
import 'presentation/pages/auth/register_page.dart';
import 'presentation/pages/patient/patient_dashboard.dart';
import 'presentation/pages/doctor/doctor_dashboard.dart';
import 'presentation/pages/admin/admin_dashboard.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812), // Standard iPhone design size
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Doctor Consultant App',
          theme: AppTheme.lightTheme,
          initialBinding: InitialBinding(),
          initialRoute: AppRoutes.splash,
          getPages: [
            GetPage(name: AppRoutes.splash, page: () => const SplashPage()),
            GetPage(name: AppRoutes.login, page: () => LoginPage()),
            GetPage(name: AppRoutes.register, page: () => RegisterPage()),
            GetPage(
              name: AppRoutes.patientDashboard,
              page: () => const PatientDashboard(),
            ),
            GetPage(
              name: AppRoutes.doctorDashboard,
              page: () => const DoctorDashboard(),
            ),
            GetPage(
              name: AppRoutes.adminDashboard,
              page: () => const AdminDashboard(),
            ),
          ],
        );
      },
    );
  }
}

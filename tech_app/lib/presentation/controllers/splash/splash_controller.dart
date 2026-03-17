import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/routes/app_routes.dart';

class SplashController extends GetxController {
  final pageController = PageController();
  var currentPage = 0.obs;

  final List<OnboardingContent> onboardingPages = [
    OnboardingContent(
      title: 'Welcome to TechApp',
      description: 'The best mobile app for your daily needs.',
      icon: Icons.rocket_launch_rounded,
    ),
    OnboardingContent(
      title: 'Fast & Secure',
      description: 'Your data is safe with us. We use state-of-the-art security protocols.',
      icon: Icons.security_rounded,
    ),
    OnboardingContent(
      title: 'Global Access',
      description: 'Access your account from anywhere around the globe seamlessly.',
      icon: Icons.language_rounded,
    ),
    OnboardingContent(
      title: 'Ready to Start?',
      description: 'Join us today and experience the difference.',
      icon: Icons.check_circle_outline_rounded,
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    _checkInitialState();
  }

  void _checkInitialState() async {
    // Determine if onboarding is complete or user is logged in
    // For now, we simulate a delay then start onboarding if needed
    final prefs = await SharedPreferences.getInstance();
    final bool hasSeenOnboarding = prefs.getBool('seenOnboarding') ?? false;

    // We can add a simple splash delay here before potentially skipping onboarding
    await Future.delayed(const Duration(milliseconds: 1000));
    
    // Skip onboarding for returning users:
    if (hasSeenOnboarding) {
      Get.offAllNamed(AppRoutes.login);
    }
  }

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  void nextPage() {
    if (currentPage.value < onboardingPages.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    } else {
      finishOnboarding();
    }
  }

  void skip() {
    finishOnboarding();
  }

  Future<void> finishOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('seenOnboarding', true);
    Get.offAllNamed(AppRoutes.login);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}

class OnboardingContent {
  final String title;
  final String description;
  final IconData icon;

  OnboardingContent({
    required this.title,
    required this.description,
    required this.icon,
  });
}

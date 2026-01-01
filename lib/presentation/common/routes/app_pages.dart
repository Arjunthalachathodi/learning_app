import 'package:get/get.dart';
import '../../welcome/welcome_screen_one.dart';
import '../../welcome/welcome_screen_two.dart';
import '../../home/homepage.dart';
import '../../course/course.dart';
import '../../streak/streak.dart';
import 'app_routes.dart';

/// Application route pages configuration for GetX
/// Defines all routes and their corresponding pages
class AppPages {
  AppPages._(); // Private constructor to prevent instantiation

  // Initial route
  static const String initial = '/';

  // All routes
  static final routes = [
    GetPage(
      name: '/',
      page: () => const OnboardingScreen(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.welcomeTwo,
      page: () => const OnboardingPracticeScreen(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeDashboardScreen(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.course,
      page: () => const MeditationLessonScreen(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.streak,
      page: () => const StreakJourneyScreen(),
      transition: Transition.downToUp,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    
    // Add more routes here as you create new screens
    // Example:
    // GetPage(
    //   name: AppRoutes.home,
    //   page: () => const HomePage(),
    //   transition: Transition.rightToLeft,
    // ),
  ];
}

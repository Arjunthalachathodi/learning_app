import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../common/common.dart';
import '../../application/controllers/home_controller.dart';
import 'widgets/home_header.dart';
import 'widgets/home_hero_card.dart';
import 'widgets/active_course_card.dart';
import 'widgets/section_header.dart';
import 'widgets/popular_courses_section.dart';
import 'widgets/live_class_card.dart';
import 'widgets/community_card.dart';
import 'widgets/testimonial_card.dart';
import 'widgets/help_card.dart';
import 'widgets/dashboard_bottom_nav.dart';
import 'widgets/home_shimmer.dart';
import 'widgets/wave_pattern_painter.dart';

class HomeDashboardScreen extends StatelessWidget {
  const HomeDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize controller
    final HomeController controller = Get.put(HomeController());

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Obx(() {
        if (controller.isLoading.value) {
          return const HomeShimmer();
        }

        if (controller.errorMessage.value.isNotEmpty &&
            controller.homeData.value == null) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Error: ${controller.errorMessage.value}',
                  style: AppTextStyles.bodyMedium,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => controller.fetchHomeData(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        return SingleChildScrollView(
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
                child: Container(
                  height: MediaQuery.of(context).size.height * 0.3,
                  color: AppColors.primary,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: CustomPaint(
                          painter: WavePatternPainter(
                            color: Colors.white.withValues(alpha: 0.12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SafeArea(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const HomeHeader(),
                      const SizedBox(height: 24),
                      const HomeHeroCard(),
                      const SizedBox(height: 24),
                      const SectionHeader(title: 'Active Courses'),
                      const SizedBox(height: 12),
                      const ActiveCourseCard(),
                      const SizedBox(height: 24),
                      const PopularCoursesSection(),
                      const SizedBox(height: 24),
                      const LiveClassCard(),
                      const SizedBox(height: 24),
                      const CommunityCard(),
                      const SizedBox(height: 24),
                      const SectionHeader(title: 'What Learners Are Saying'),
                      const SizedBox(height: 12),
                      const TestimonialCard(),
                      const SizedBox(height: 24),
                      const HelpCard(),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }),

      bottomNavigationBar: const DashboardBottomNav(),
    );
  }
}

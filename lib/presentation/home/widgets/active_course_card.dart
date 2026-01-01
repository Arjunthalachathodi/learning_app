import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../common/common.dart';
import '../../../application/controllers/home_controller.dart';

class ActiveCourseCard extends StatelessWidget {
  const ActiveCourseCard({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.find<HomeController>();

    return Obx(() {
      final activeCourse = controller.activeCourse;
      
      if (activeCourse == null) {
        return const SizedBox.shrink();
      }

      final progress = activeCourse.progress / 100.0;
      final testsText = '${activeCourse.testsCompleted}/${activeCourse.totalTests} Tests';

      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Color.fromRGBO(0, 0, 0, 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            SizedBox(
              width: 50,
              height: 50,
              child: CircularProgressIndicator(
                value: progress,
                color: AppColors.primary,
                strokeWidth: 4,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    activeCourse.title,
                    style: AppTextStyles.bodyLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    testsText,
                    style: AppTextStyles.bodySmall,
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () {},
              child: const Text('Continue'),
            )
          ],
        ),
      );
    });
  }
}

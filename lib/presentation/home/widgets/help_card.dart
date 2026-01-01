import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../common/common.dart';
import '../../../application/controllers/home_controller.dart';

class HelpCard extends StatelessWidget {
  const HelpCard({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.find<HomeController>();

    return Obx(() {
      final support = controller.support;

      if (support == null) {
        return const SizedBox.shrink();
      }

      return Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        support.title,
                        style: AppTextStyles.h4.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        support.description,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '"${support.exampleQuestion}"',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                CircleAvatar(
                  radius: 40,
                  backgroundColor: const Color(0xFFFFEBEE),
                  backgroundImage: AssetImage(AppAssets.contactSupport),
                  onBackgroundImageError: (exception, stackTrace) {
                    // Handle error
                  },
                ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              children: support.actions.asMap().entries.map((entry) {
                final index = entry.key;
                final action = entry.value;
                final isChat = action.type == 'chat';
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: index < support.actions.length - 1 ? 16 : 0,
                    ),
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        isChat ? Icons.chat_bubble_outline : Icons.phone_outlined,
                        size: 20,
                      ),
                      label: Text(action.label),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: BorderSide(color: Colors.grey.shade300),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            )
          ],
        ),
      );
    });
  }
}

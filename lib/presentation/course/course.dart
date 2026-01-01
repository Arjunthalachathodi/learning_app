import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:chewie/chewie.dart';
import 'package:shimmer/shimmer.dart';
import '../../application/controllers/course_controller.dart';

import 'widgets/course_shimmer.dart';
import '../common/common.dart';

class MeditationLessonScreen extends StatelessWidget {
  const MeditationLessonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CourseController controller = Get.put(CourseController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
      ),
      body: Obx(() {

// ...

          if (controller.isLoading.value) {
            return const CourseShimmer();
          }

        if (controller.errorMessage.value.isNotEmpty && controller.videoDetails.value == null) {
           return Center(
             child: Column(
               mainAxisAlignment: MainAxisAlignment.center,
               children: [
                 Text('Error: ${controller.errorMessage.value}'),
                 ElevatedButton(onPressed: controller.fetchVideoDetails, child: const Text('Retry')),
               ],
             ),
           );
        }

        final details = controller.videoDetails.value;
        if (details == null) return const SizedBox.shrink();

        final currentVideo = controller.currentVideo;

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _videoPreview(controller),

              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      currentVideo?.title ?? 'Select a video',
                      style: AppTextStyles.h4,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      currentVideo?.description ?? '',
                      style: AppTextStyles.bodyMedium
                          .copyWith(color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFFEFFFFC),
                      Color(0xFFF4FFFD),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(32),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      details.videos.title,
                      style: AppTextStyles.h4.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: details.videos.videoList.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 16),
                      itemBuilder: (context, index) {
                        final video = details.videos.videoList[index];
                        return GestureDetector(
                          onTap: () {
                             if (video.status != 'locked') {
                               controller.currentVideoId.value = video.id;
                             } else {
                               Get.snackbar('Locked', 'This video is currently locked', snackPosition: SnackPosition.BOTTOM);
                             }
                          },
                          child: _journeyItem(
                            title: video.title,
                            subtitle: video.description,
                            status: video.status, // completed, locked, or other
                            isCurrent: currentVideo?.id == video.id,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  // ================== WIDGETS ==================

  Widget _videoPreview(CourseController controller) {
    if (controller.isVideoInitialized.value && controller.chewieController != null) {
      return AspectRatio(
        aspectRatio: 16 / 9,
        child: Chewie(
          controller: controller.chewieController!,
        ),
      );
    }

    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        width: double.infinity,
        height: 200,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Center(
          child: Icon(
            Icons.videocam_outlined,
            size: 64,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _journeyItem({
    required String title,
    required String subtitle,
    required String status,
    bool isCurrent = false,
  }) {
    final bool isCompleted = status.toLowerCase() == 'completed';
    final bool isLocked = status.toLowerCase() == 'locked';

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: isCompleted ? AppColors.primary : AppColors.greyLight,
                shape: BoxShape.circle,
                border: isCurrent && !isCompleted ? Border.all(color: AppColors.primary, width: 2) : null,
              ),
              child: Icon(
                isCompleted
                    ? Icons.check
                    : isLocked
                        ? Icons.lock
                        : Icons.play_arrow,
                color: isCompleted 
                    ? Colors.white 
                    : (isCurrent ? AppColors.primary : Colors.white),
                size: 16,
              ),
            ),
            if (!isLocked) // Use logic to show line if next item exists, simplified for now
              Container(
                width: 2,
                height: 40,
                color: AppColors.primary.withValues(alpha: 0.3),
              ),
          ],
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Container(
            margin: const EdgeInsets.only(bottom: 0), // Removed margin since ListView handles spacing
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isCurrent ? Colors.white : Colors.white.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(16),
              border: isCurrent ? Border.all(color: AppColors.primary.withValues(alpha: 0.3)) : null,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                         title, 
                         style: AppTextStyles.bodyLarge.copyWith(
                           color: isLocked ? Colors.grey : Colors.black87,
                           fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                         ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                CircleAvatar(
                  radius: 18,
                  backgroundColor: isCurrent ? AppColors.primary : AppColors.greyLight,
                  child: Icon(
                    Icons.play_arrow,
                    color: isCurrent ? Colors.white : AppColors.textPrimary,
                    size: 18,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}


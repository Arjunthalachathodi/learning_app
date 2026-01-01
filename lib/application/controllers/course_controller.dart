import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import '../../domain/models/video_details_model.dart';
import '../../infrastructure/services/course_api_service.dart';

class CourseController extends GetxController {
  final CourseApiService _apiService = CourseApiService();

  final Rx<VideoDetailsResponse?> videoDetails = Rx<VideoDetailsResponse?>(null);
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxInt currentVideoId = 1.obs;
  
  // Video Player Controllers
  VideoPlayerController? _videoPlayerController;
  ChewieController? chewieController;
  final RxBool isVideoInitialized = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchVideoDetails();
    
    // Listen for video selection changes to play new video
    ever(currentVideoId, (_) {
      _initializeVideoPlayer();
    });
  }

  @override
  void onClose() {
    _disposeVideoPlayer();
    super.onClose();
  }

  Future<void> fetchVideoDetails() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final data = await _apiService.getVideoDetails();
      videoDetails.value = data;
      
      // select first video if available
      if (data.videos.videoList.isNotEmpty) {
        currentVideoId.value = data.videos.videoList.first.id;
        // The listener on currentVideoId will handle initialization
      }
    } catch (e) {
      errorMessage.value = e.toString();
      Get.snackbar(
        'Error',
        'Failed to load course data. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  VideoItem? get currentVideo {
    final list = videoDetails.value?.videos.videoList;
    if (list != null && list.isNotEmpty) {
      try {
        return list.firstWhere((v) => v.id == currentVideoId.value);
      } catch (e) {
        return list.first;
      }
    }
    return null;
  }

  Future<void> _initializeVideoPlayer() async {
    _disposeVideoPlayer();
    isVideoInitialized.value = false;

    final video = currentVideo;
    if (video == null || video.videoUrl.isEmpty) return;

    try {
      _videoPlayerController = VideoPlayerController.networkUrl(
        Uri.parse(video.videoUrl),
      );

      await _videoPlayerController!.initialize();

      chewieController = ChewieController(
        videoPlayerController: _videoPlayerController!,
        autoPlay: true,
        looping: false,
        aspectRatio: _videoPlayerController!.value.aspectRatio,
        errorBuilder: (context, errorMessage) {
          return Center(
            child: Text(
              errorMessage,
              style: const TextStyle(color: Colors.white),
            ),
          );
        },
      );

      isVideoInitialized.value = true;
    } on UnimplementedError catch (_) {
      Get.snackbar(
        'Plugin Error',
        'Video plugin not initialized. Try: "flutter clean" and reinstall the app.',
        duration: const Duration(seconds: 5),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
    } catch (e) {
      // print("Error initializing video player: $e");
      Get.snackbar('Error', 'Could not play video: $e');
    }
  }

  void _disposeVideoPlayer() {
    _videoPlayerController?.dispose();
    chewieController?.dispose();
    _videoPlayerController = null;
    chewieController = null;
  }
}


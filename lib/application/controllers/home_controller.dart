import 'package:get/get.dart';
import '../../domain/models/home_response_model.dart';
import '../../infrastructure/services/home_api_service.dart';

class HomeController extends GetxController {
  final HomeApiService _apiService = HomeApiService();

  final Rx<HomeResponseModel?> homeData = Rx<HomeResponseModel?>(null);
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchHomeData();
  }

  Future<void> fetchHomeData() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final data = await _apiService.getHomeData();
      homeData.value = data;
    } catch (e) {
      errorMessage.value = e.toString();
      Get.snackbar(
        'Error',
        'Failed to load home data. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Getters for easy access
  UserModel? get user => homeData.value?.user;
  List<HeroBannerModel> get heroBanners => homeData.value?.heroBanners ?? [];
  ActiveCourseModel? get activeCourse => homeData.value?.activeCourse;
  List<PopularCourseCategoryModel> get popularCourses =>
      homeData.value?.popularCourses ?? [];
  LiveSessionModel? get liveSession => homeData.value?.liveSession;
  CommunityModel? get community => homeData.value?.community;
  List<TestimonialModel> get testimonials =>
      homeData.value?.testimonials ?? [];
  SupportModel? get support => homeData.value?.support;

  // Get active banner
  HeroBannerModel? get activeBanner {
    try {
      return heroBanners.firstWhere((banner) => banner.isActive);
    } catch (e) {
      return heroBanners.isNotEmpty ? heroBanners.first : null;
    }
  }

  // Get active testimonial
  TestimonialModel? get activeTestimonial {
    try {
      return testimonials.firstWhere((testimonial) => testimonial.isActive);
    } catch (e) {
      return testimonials.isNotEmpty ? testimonials.first : null;
    }
  }

  // Get courses for selected category
  List<CourseModel> getCoursesForCategory(String categoryName) {
    try {
      final category = popularCourses.firstWhere(
        (cat) => cat.name == categoryName,
      );
      return category.courses;
    } catch (e) {
      return [];
    }
  }
}


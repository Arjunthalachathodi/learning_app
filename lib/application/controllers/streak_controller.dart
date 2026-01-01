import 'package:get/get.dart';
import '../../domain/models/streak_response_model.dart';
import '../../infrastructure/services/streak_api_service.dart';

class StreakController extends GetxController {
  final StreakApiService _apiService = StreakApiService();

  final Rx<StreakResponseModel?> streakData = Rx<StreakResponseModel?>(null);
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchStreakData();
  }

  Future<void> fetchStreakData() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final data = await _apiService.getStreakData();
      streakData.value = data;
    } catch (e) {
      errorMessage.value = e.toString();
      Get.snackbar(
        'Error',
        'Failed to load streak data. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Getters for easy access
  int get currentDay => streakData.value?.currentDay ?? 0;
  int get totalDays => streakData.value?.totalDays ?? 0;
  List<DayModel> get days => streakData.value?.days ?? [];

  // Get current day data
  DayModel? get currentDayData {
    try {
      return days.firstWhere((day) => day.isCurrent);
    } catch (e) {
      return null;
    }
  }

  // Get day by number
  DayModel? getDayByNumber(int dayNumber) {
    try {
      return days.firstWhere((day) => day.dayNumber == dayNumber);
    } catch (e) {
      return null;
    }
  }
}


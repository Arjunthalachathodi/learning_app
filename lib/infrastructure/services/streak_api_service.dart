import '../networking/api_endpoints.dart';
import '../networking/dio_client.dart';
import '../../domain/models/streak_response_model.dart';

class StreakApiService {
  final DioClient _dioClient = DioClient();

  Future<StreakResponseModel> getStreakData() async {
    try {
      final response = await _dioClient.get(ApiEndpoints.streak);

      if (response.statusCode == 200) {
        return StreakResponseModel.fromJson(response.data);
      } else {
        throw Exception('Failed to load streak data: ${response.statusCode}');
      }
    } catch (e) {
      rethrow;
    }
  }
}



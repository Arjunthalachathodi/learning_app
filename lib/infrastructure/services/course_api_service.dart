import '../networking/api_endpoints.dart';
import '../networking/dio_client.dart';
import '../../domain/models/video_details_model.dart';

class CourseApiService {
  final DioClient _dioClient = DioClient();
//apiservice
  Future<VideoDetailsResponse> getVideoDetails() async {
    try {
      final response = await _dioClient.get(ApiEndpoints.videoDetails);

      if (response.statusCode == 200) {
        return VideoDetailsResponse.fromJson(response.data);
      } else {
        throw Exception('Failed to load video details: ${response.statusCode}');
      }
    } catch (e) {
      rethrow;
    }
  }
}

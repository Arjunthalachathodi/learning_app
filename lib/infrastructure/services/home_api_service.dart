import '../networking/api_endpoints.dart';
import '../networking/dio_client.dart';
import '../../domain/models/home_response_model.dart';

class HomeApiService {
  final DioClient _dioClient = DioClient();

  Future<HomeResponseModel> getHomeData() async {
    try {
      final response = await _dioClient.get(ApiEndpoints.home);

      if (response.statusCode == 200) {
        return HomeResponseModel.fromJson(response.data);
      } else {
        throw Exception('Failed to load home data: ${response.statusCode}');
      }
    } catch (e) {
      rethrow;
    }
  }
}



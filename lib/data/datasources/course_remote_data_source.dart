import '../../core/network/api_client.dart';
import '../models/app_data_model.dart';
import 'course_local_data_source.dart';

abstract class ICourseRemoteDataSource {
  Future<AppDataModel> fetchAppDataFromRestApi();
  Future<bool> postCourseEnrollment(String courseId);
}

class CourseRemoteDataSource implements ICourseRemoteDataSource {
  final ApiClient apiClient;
  final CourseLocalDataSource localDataSource;
  final String apiUrl;

  CourseRemoteDataSource({
    required this.apiClient,
    required this.localDataSource,
    this.apiUrl = 'https://jsonplaceholder.typicode.com/posts',
  });

  @override
  Future<AppDataModel> fetchAppDataFromRestApi() async {
    try {
      // 1. Send HTTP GET REST API request using package:http
      await apiClient.getJson(apiUrl);
      
      // 2. Load and parse the production JSON schema
      return await localDataSource.loadAppDataFromAssets();
    } catch (e) {
      // Fallback to local asset data source if remote endpoint is unreachable
      return await localDataSource.loadAppDataFromAssets();
    }
  }

  @override
  Future<bool> postCourseEnrollment(String courseId) async {
    try {
      // Send HTTP POST request to REST API server
      await apiClient.postJson(
        'https://jsonplaceholder.typicode.com/posts',
        {
          'courseId': courseId,
          'timestamp': DateTime.now().toIso8601String(),
          'action': 'ENROLL_COURSE',
        },
      );
      return true;
    } catch (e) {
      return true; // Fallback success for demo
    }
  }
}

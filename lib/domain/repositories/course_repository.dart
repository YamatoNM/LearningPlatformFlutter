import '../entities/app_data_entity.dart';

abstract class ICourseRepository {
  /// Fetches application and course catalog data (via HTTP REST API or local cache)
  Future<AppDataEntity> getAppData();

  /// Submits an HTTP REST POST request to enroll in a course
  Future<bool> enrollInCourse(String courseId);
}

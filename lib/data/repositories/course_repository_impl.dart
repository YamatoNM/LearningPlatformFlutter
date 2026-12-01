import '../../domain/entities/app_data_entity.dart';
import '../../domain/repositories/course_repository.dart';
import '../datasources/course_remote_data_source.dart';

class CourseRepositoryImpl implements ICourseRepository {
  final ICourseRemoteDataSource remoteDataSource;

  CourseRepositoryImpl({required this.remoteDataSource});

  @override
  Future<AppDataEntity> getAppData() async {
    return await remoteDataSource.fetchAppDataFromRestApi();
  }

  @override
  Future<bool> enrollInCourse(String courseId) async {
    return await remoteDataSource.postCourseEnrollment(courseId);
  }
}

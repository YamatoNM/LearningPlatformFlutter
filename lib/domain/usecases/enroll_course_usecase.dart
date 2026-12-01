import '../../core/usecase/usecase.dart';
import '../repositories/course_repository.dart';

class EnrollCourseParams {
  final String courseId;
  const EnrollCourseParams({required this.courseId});
}

class EnrollCourseUseCase implements UseCase<bool, EnrollCourseParams> {
  final ICourseRepository repository;

  EnrollCourseUseCase(this.repository);

  @override
  Future<bool> call(EnrollCourseParams params) async {
    return await repository.enrollInCourse(params.courseId);
  }
}

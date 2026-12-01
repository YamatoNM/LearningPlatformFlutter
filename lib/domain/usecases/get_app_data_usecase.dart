import '../../core/usecase/usecase.dart';
import '../entities/app_data_entity.dart';
import '../repositories/course_repository.dart';

class GetAppDataUseCase implements UseCase<AppDataEntity, NoParams> {
  final ICourseRepository repository;

  GetAppDataUseCase(this.repository);

  @override
  Future<AppDataEntity> call(NoParams params) async {
    return await repository.getAppData();
  }
}

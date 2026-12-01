import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/usecase/usecase.dart';
import '../../domain/entities/app_data_entity.dart';
import '../../domain/entities/course_entity.dart';
import '../../domain/entities/sort_option.dart';
import '../../domain/usecases/enroll_course_usecase.dart';
import '../../domain/usecases/get_app_data_usecase.dart';
import 'course_state.dart';

class CourseCubit extends Cubit<CourseState> {
  final GetAppDataUseCase getAppDataUseCase;
  final EnrollCourseUseCase enrollCourseUseCase;

  AppDataEntity? _currentAppData;
  String _searchQuery = '';
  String _selectedCategory = 'All';
  SortOption _sortOption = SortOption.ratingDesc;

  CourseCubit({
    required this.getAppDataUseCase,
    required this.enrollCourseUseCase,
  }) : super(const CourseInitialState());

  /// Loads application data via Clean Architecture UseCase -> Repository -> Data Source (HTTP REST API / JSON)
  Future<void> fetchAppData() async {
    emit(const CourseLoadingState());
    try {
      final appData = await getAppDataUseCase(const NoParams());
      _currentAppData = appData;
      _applyFilterAndEmit();
    } catch (e) {
      emit(CourseErrorState(
          errorMessage: 'Error loading data via HTTP REST API: ${e.toString()}'));
    }
  }

  /// Triggers HTTP REST POST request to enroll in a course
  Future<bool> enrollInCourse(String courseId) async {
    try {
      return await enrollCourseUseCase(EnrollCourseParams(courseId: courseId));
    } catch (e) {
      return false;
    }
  }

  /// Triggers simulated error state for requirement verification
  void triggerSimulatedError() {
    emit(const CourseErrorState(
      errorMessage:
          'Simulated HTTP 500 REST API Error: Server unavailable. Try refreshing data.',
    ));
  }

  void updateSearchQuery(String query) {
    _searchQuery = query;
    _applyFilterAndEmit();
  }

  void selectCategory(String category) {
    _selectedCategory = category;
    _applyFilterAndEmit();
  }

  void changeSortOption(SortOption option) {
    _sortOption = option;
    _applyFilterAndEmit();
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedCategory = 'All';
    _applyFilterAndEmit();
  }

  void toggleFavorite(String courseId) {
    if (_currentAppData == null) return;

    final updatedCourses = _currentAppData!.courses.map((course) {
      if (course.id == courseId) {
        return course.copyWith(isFavorite: !course.isFavorite);
      }
      return course;
    }).toList();

    _currentAppData = _currentAppData!.copyWith(courses: updatedCourses);
    _applyFilterAndEmit();
  }

  void toggleLessonCompleted(String courseId, String lessonId) {
    if (_currentAppData == null) return;

    final updatedCourses = _currentAppData!.courses.map((course) {
      if (course.id == courseId) {
        final updatedLessons = course.lessons.map((lesson) {
          if (lesson.id == lessonId && !lesson.locked) {
            return lesson.copyWith(completed: !lesson.completed);
          }
          return lesson;
        }).toList();

        return course.copyWith(lessons: updatedLessons);
      }
      return course;
    }).toList();

    _currentAppData = _currentAppData!.copyWith(courses: updatedCourses);
    _applyFilterAndEmit();
  }

  void _applyFilterAndEmit() {
    if (_currentAppData == null) return;

    List<CourseEntity> result = List.from(_currentAppData!.courses);

    if (_selectedCategory != 'All') {
      result = result
          .where((c) =>
              c.category.toLowerCase() == _selectedCategory.toLowerCase())
          .toList();
    }

    if (_searchQuery.trim().isNotEmpty) {
      final query = _searchQuery.trim().toLowerCase();
      result = result.where((c) {
        return c.title.toLowerCase().contains(query) ||
            c.author.toLowerCase().contains(query) ||
            c.category.toLowerCase().contains(query) ||
            c.description.toLowerCase().contains(query);
      }).toList();
    }

    switch (_sortOption) {
      case SortOption.titleAsc:
        result.sort((a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()));
        break;
      case SortOption.ratingDesc:
        result.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case SortOption.priceAsc:
        result.sort((a, b) => a.price.compareTo(b.price));
        break;
      case SortOption.durationDesc:
        result.sort((a, b) => b.durationMinutes.compareTo(a.durationMinutes));
        break;
    }

    if (result.isEmpty) {
      emit(CourseEmptyState(
        appData: _currentAppData!,
        searchQuery: _searchQuery,
        selectedCategory: _selectedCategory,
        message: 'No courses found matching "$_searchQuery" in "$_selectedCategory".',
      ));
    } else {
      emit(CourseSuccessState(
        appData: _currentAppData!,
        filteredCourses: result,
        searchQuery: _searchQuery,
        selectedCategory: _selectedCategory,
        sortOption: _sortOption,
      ));
    }
  }
}

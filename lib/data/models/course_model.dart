import '../../domain/entities/course_entity.dart';
import 'lesson_model.dart';

class CourseModel extends CourseEntity {
  const CourseModel({
    required super.id,
    required super.title,
    required super.category,
    required super.author,
    required super.duration,
    required super.durationMinutes,
    required super.lessonCount,
    required super.rating,
    required super.price,
    super.isFavorite,
    required super.heroLabel,
    required super.heroImageUrl,
    required super.videoCount,
    required super.classCount,
    required super.description,
    required super.lessons,
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    final heroMap = json['hero'] as Map<String, dynamic>? ?? {};
    final lessonsList = (json['lessons'] as List<dynamic>?)
            ?.map((e) => LessonModel.fromJson(e as Map<String, dynamic>))
            .toList() ??
        [];

    return CourseModel(
      id: json['id'] as String,
      title: json['title'] as String,
      category: json['category'] as String? ?? 'General',
      author: json['author'] as String? ?? 'Instructor',
      duration: json['duration'] as String,
      durationMinutes: json['durationMinutes'] as int? ?? 0,
      lessonCount: json['lessonCount'] as int? ?? 0,
      rating: (json['rating'] as num).toDouble(),
      price: (json['price'] as num).toDouble(),
      isFavorite: json['isFavorite'] as bool? ?? false,
      heroLabel: heroMap['label'] as String? ?? 'COURSE',
      heroImageUrl: heroMap['imageUrl'] as String? ?? '',
      videoCount: heroMap['videoCount'] as int? ?? 0,
      classCount: heroMap['classCount'] as int? ?? 0,
      description: json['description'] as String? ?? '',
      lessons: lessonsList,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'author': author,
      'duration': duration,
      'durationMinutes': durationMinutes,
      'lessonCount': lessonCount,
      'rating': rating,
      'price': price,
      'isFavorite': isFavorite,
      'hero': {
        'label': heroLabel,
        'imageUrl': heroImageUrl,
        'videoCount': videoCount,
        'classCount': classCount,
      },
      'description': description,
      'lessons': lessons
          .map((l) => LessonModel(
                id: l.id,
                title: l.title,
                duration: l.duration,
                durationSeconds: l.durationSeconds,
                completed: l.completed,
                locked: l.locked,
              ).toJson())
          .toList(),
    };
  }
}

import 'lesson_entity.dart';

class CourseEntity {
  final String id;
  final String title;
  final String category;
  final String author;
  final String duration;
  final int durationMinutes;
  final int lessonCount;
  final double rating;
  final double price;
  final bool isFavorite;
  final String heroLabel;
  final String heroImageUrl;
  final int videoCount;
  final int classCount;
  final String description;
  final List<LessonEntity> lessons;

  const CourseEntity({
    required this.id,
    required this.title,
    required this.category,
    required this.author,
    required this.duration,
    required this.durationMinutes,
    required this.lessonCount,
    required this.rating,
    required this.price,
    this.isFavorite = false,
    required this.heroLabel,
    required this.heroImageUrl,
    required this.videoCount,
    required this.classCount,
    required this.description,
    required this.lessons,
  });

  bool get isFree => price == 0.0;

  String get formattedPrice => isFree ? 'Free' : '\$${price.toStringAsFixed(2)}';

  String get formattedRating => rating.toStringAsFixed(1);

  CourseEntity copyWith({
    String? id,
    String? title,
    String? category,
    String? author,
    String? duration,
    int? durationMinutes,
    int? lessonCount,
    double? rating,
    double? price,
    bool? isFavorite,
    String? heroLabel,
    String? heroImageUrl,
    int? videoCount,
    int? classCount,
    String? description,
    List<LessonEntity>? lessons,
  }) {
    return CourseEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      author: author ?? this.author,
      duration: duration ?? this.duration,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      lessonCount: lessonCount ?? this.lessonCount,
      rating: rating ?? this.rating,
      price: price ?? this.price,
      isFavorite: isFavorite ?? this.isFavorite,
      heroLabel: heroLabel ?? this.heroLabel,
      heroImageUrl: heroImageUrl ?? this.heroImageUrl,
      videoCount: videoCount ?? this.videoCount,
      classCount: classCount ?? this.classCount,
      description: description ?? this.description,
      lessons: lessons ?? this.lessons,
    );
  }
}

class LessonEntity {
  final String id;
  final String title;
  final String duration;
  final int durationSeconds;
  final bool completed;
  final bool locked;

  const LessonEntity({
    required this.id,
    required this.title,
    required this.duration,
    required this.durationSeconds,
    required this.completed,
    required this.locked,
  });

  LessonEntity copyWith({
    String? id,
    String? title,
    String? duration,
    int? durationSeconds,
    bool? completed,
    bool? locked,
  }) {
    return LessonEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      duration: duration ?? this.duration,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      completed: completed ?? this.completed,
      locked: locked ?? this.locked,
    );
  }
}

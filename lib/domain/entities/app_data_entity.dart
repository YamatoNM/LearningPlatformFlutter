import 'course_entity.dart';

class HeaderEntity {
  final String greeting;
  final String subtitle;
  final String avatarUrl;
  final bool hasUnreadNotification;

  const HeaderEntity({
    required this.greeting,
    required this.subtitle,
    required this.avatarUrl,
    required this.hasUnreadNotification,
  });
}

class LearnedTodayEntity {
  final String title;
  final int learnedMinutes;
  final int goalMinutes;
  final String formatted;
  final double progress;

  const LearnedTodayEntity({
    required this.title,
    required this.learnedMinutes,
    required this.goalMinutes,
    required this.formatted,
    required this.progress,
  });
}

class LearningPlanItemEntity {
  final String id;
  final String title;
  final int completed;
  final int total;
  final double progress;

  const LearningPlanItemEntity({
    required this.id,
    required this.title,
    required this.completed,
    required this.total,
    required this.progress,
  });
}

class MeetupEntity {
  final String title;
  final String subtitle;
  final String imageUrl;

  const MeetupEntity({
    required this.title,
    required this.subtitle,
    required this.imageUrl,
  });
}

class AppDataEntity {
  final HeaderEntity header;
  final LearnedTodayEntity learnedToday;
  final List<LearningPlanItemEntity> learningPlanItems;
  final MeetupEntity meetup;
  final List<CourseEntity> courses;

  const AppDataEntity({
    required this.header,
    required this.learnedToday,
    required this.learningPlanItems,
    required this.meetup,
    required this.courses,
  });

  AppDataEntity copyWith({
    HeaderEntity? header,
    LearnedTodayEntity? learnedToday,
    List<LearningPlanItemEntity>? learningPlanItems,
    MeetupEntity? meetup,
    List<CourseEntity>? courses,
  }) {
    return AppDataEntity(
      header: header ?? this.header,
      learnedToday: learnedToday ?? this.learnedToday,
      learningPlanItems: learningPlanItems ?? this.learningPlanItems,
      meetup: meetup ?? this.meetup,
      courses: courses ?? this.courses,
    );
  }
}

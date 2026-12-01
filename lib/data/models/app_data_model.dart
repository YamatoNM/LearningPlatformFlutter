import '../../domain/entities/app_data_entity.dart';
import '../../domain/entities/course_entity.dart';
import 'course_model.dart';

class HeaderModel extends HeaderEntity {
  const HeaderModel({
    required super.greeting,
    required super.subtitle,
    required super.avatarUrl,
    required super.hasUnreadNotification,
  });

  factory HeaderModel.fromJson(Map<String, dynamic> json) {
    return HeaderModel(
      greeting: json['greeting'] as String? ?? 'Hi, Student',
      subtitle: json['subtitle'] as String? ?? 'Let’s start learning',
      avatarUrl: json['avatarUrl'] as String? ?? '',
      hasUnreadNotification:
          json['notification']?['hasUnread'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'greeting': greeting,
        'subtitle': subtitle,
        'avatarUrl': avatarUrl,
        'notification': {'hasUnread': hasUnreadNotification},
      };
}

class LearnedTodayModel extends LearnedTodayEntity {
  const LearnedTodayModel({
    required super.title,
    required super.learnedMinutes,
    required super.goalMinutes,
    required super.formatted,
    required super.progress,
  });

  factory LearnedTodayModel.fromJson(Map<String, dynamic> json) {
    return LearnedTodayModel(
      title: json['title'] as String? ?? 'Learned today',
      learnedMinutes: json['learnedMinutes'] as int? ?? 0,
      goalMinutes: json['goalMinutes'] as int? ?? 60,
      formatted: json['formatted'] as String? ?? '0min / 60min',
      progress: (json['progress'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() => {
        'title': title,
        'learnedMinutes': learnedMinutes,
        'goalMinutes': goalMinutes,
        'formatted': formatted,
        'progress': progress,
      };
}

class LearningPlanItemModel extends LearningPlanItemEntity {
  const LearningPlanItemModel({
    required super.id,
    required super.title,
    required super.completed,
    required super.total,
    required super.progress,
  });

  factory LearningPlanItemModel.fromJson(Map<String, dynamic> json) {
    return LearningPlanItemModel(
      id: json['id'] as String,
      title: json['title'] as String,
      completed: json['completed'] as int? ?? 0,
      total: json['total'] as int? ?? 1,
      progress: (json['progress'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'completed': completed,
        'total': total,
        'progress': progress,
      };
}

class MeetupModel extends MeetupEntity {
  const MeetupModel({
    required super.title,
    required super.subtitle,
    required super.imageUrl,
  });

  factory MeetupModel.fromJson(Map<String, dynamic> json) {
    return MeetupModel(
      title: json['title'] as String? ?? 'Meetup',
      subtitle: json['subtitle'] as String? ?? 'Off-line exchange',
      imageUrl: json['imageUrl'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'title': title,
        'subtitle': subtitle,
        'imageUrl': imageUrl,
      };
}

class AppDataModel extends AppDataEntity {
  const AppDataModel({
    required super.header,
    required super.learnedToday,
    required super.learningPlanItems,
    required super.meetup,
    required super.courses,
  });

  factory AppDataModel.fromJson(Map<String, dynamic> json) {
    final home = json['homePage'] as Map<String, dynamic>? ?? {};
    final List<CourseEntity> coursesList = (json['courses'] as List<dynamic>?)
            ?.map<CourseEntity>((e) => CourseModel.fromJson(e as Map<String, dynamic>))
            .toList() ??
        <CourseEntity>[];

    final List<LearningPlanItemEntity> planItems = (home['learningPlan']?['items'] as List<dynamic>?)
            ?.map<LearningPlanItemEntity>((e) => LearningPlanItemModel.fromJson(e as Map<String, dynamic>))
            .toList() ??
        <LearningPlanItemEntity>[];

    return AppDataModel(
      header: HeaderModel.fromJson(
        home['header'] as Map<String, dynamic>? ?? {},
      ),
      learnedToday: LearnedTodayModel.fromJson(
        home['learnedToday'] as Map<String, dynamic>? ?? {},
      ),
      learningPlanItems: planItems,
      meetup: MeetupModel.fromJson(
        home['meetup'] as Map<String, dynamic>? ?? {},
      ),
      courses: coursesList,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'homePage': {
        'header': (header as HeaderModel).toJson(),
        'learnedToday': (learnedToday as LearnedTodayModel).toJson(),
        'learningPlan': {
          'items': learningPlanItems
              .map((e) => (e as LearningPlanItemModel).toJson())
              .toList(),
        },
        'meetup': (meetup as MeetupModel).toJson(),
      },
      'courses': courses.map((c) => (c as CourseModel).toJson()).toList(),
    };
  }
}

class StreakResponseModel {
  final int currentDay;
  final int totalDays;
  final List<DayModel> days;

  StreakResponseModel({
    required this.currentDay,
    required this.totalDays,
    required this.days,
  });

  factory StreakResponseModel.fromJson(Map<String, dynamic> json) {
    return StreakResponseModel(
      currentDay: json['current_day'] ?? 0,
      totalDays: json['total_days'] ?? 0,
      days: (json['days'] as List? ?? [])
          .map((e) => DayModel.fromJson(e))
          .toList(),
    );
  }
}

class DayModel {
  final int id;
  final int dayNumber;
  final String label;
  final bool isCompleted;
  final bool isCurrent;
  final TopicModel topic;

  DayModel({
    required this.id,
    required this.dayNumber,
    required this.label,
    required this.isCompleted,
    required this.isCurrent,
    required this.topic,
  });

  factory DayModel.fromJson(Map<String, dynamic> json) {
    return DayModel(
      id: json['id'] ?? 0,
      dayNumber: json['day_number'] ?? 0,
      label: json['label'] ?? '',
      isCompleted: json['is_completed'] ?? false,
      isCurrent: json['is_current'] ?? false,
      topic: TopicModel.fromJson(json['topic']),
    );
  }
}

class TopicModel {
  final String title;
  final List<ModuleModel> modules;

  TopicModel({
    required this.title,
    required this.modules,
  });

  factory TopicModel.fromJson(Map<String, dynamic> json) {
    return TopicModel(
      title: json['title'] ?? '',
      modules: (json['modules'] as List? ?? [])
          .map((e) => ModuleModel.fromJson(e))
          .toList(),
    );
  }
}

class ModuleModel {
  final String name;
  final String description;

  ModuleModel({
    required this.name,
    required this.description,
  });

  factory ModuleModel.fromJson(Map<String, dynamic> json) {
    return ModuleModel(
      name: json['name'] ?? '',
      description: json['description'] ?? '',
    );
  }
}


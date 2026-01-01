class HomeResponseModel {
  final UserModel user;
  final List<HeroBannerModel> heroBanners;
  final ActiveCourseModel activeCourse;
  final List<PopularCourseCategoryModel> popularCourses;
  final LiveSessionModel liveSession;
  final CommunityModel community;
  final List<TestimonialModel> testimonials;
  final SupportModel support;

  HomeResponseModel({
    required this.user,
    required this.heroBanners,
    required this.activeCourse,
    required this.popularCourses,
    required this.liveSession,
    required this.community,
    required this.testimonials,
    required this.support,
  });

  factory HomeResponseModel.fromJson(Map<String, dynamic> json) {
    return HomeResponseModel(
      user: UserModel.fromJson(json['user']),
      heroBanners: (json['hero_banners'] as List)
          .map((e) => HeroBannerModel.fromJson(e))
          .toList(),
      activeCourse: ActiveCourseModel.fromJson(json['active_course']),
      popularCourses: (json['popular_courses'] as List)
          .map((e) => PopularCourseCategoryModel.fromJson(e))
          .toList(),
      liveSession: LiveSessionModel.fromJson(json['live_session']),
      community: CommunityModel.fromJson(json['community']),
      testimonials: (json['testimonials'] as List)
          .map((e) => TestimonialModel.fromJson(e))
          .toList(),
      support: SupportModel.fromJson(json['support']),
    );
  }
}

class UserModel {
  final String name;
  final String greeting;
  final StreakModel streak;

  UserModel({
    required this.name,
    required this.greeting,
    required this.streak,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'] ?? '',
      greeting: json['greeting'] ?? '',
      streak: StreakModel.fromJson(json['streak']),
    );
  }
}

class StreakModel {
  final int days;
  final String icon;

  StreakModel({
    required this.days,
    required this.icon,
  });

  factory StreakModel.fromJson(Map<String, dynamic> json) {
    return StreakModel(
      days: json['days'] ?? 0,
      icon: json['icon'] ?? '',
    );
  }
}

class HeroBannerModel {
  final int id;
  final String title;
  final String image;
  final bool isActive;

  HeroBannerModel({
    required this.id,
    required this.title,
    required this.image,
    required this.isActive,
  });

  factory HeroBannerModel.fromJson(Map<String, dynamic> json) {
    return HeroBannerModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      image: json['image'] ?? '',
      isActive: json['is_active'] ?? false,
    );
  }
}

class ActiveCourseModel {
  final int id;
  final String title;
  final int progress;
  final int testsCompleted;
  final int totalTests;

  ActiveCourseModel({
    required this.id,
    required this.title,
    required this.progress,
    required this.testsCompleted,
    required this.totalTests,
  });

  factory ActiveCourseModel.fromJson(Map<String, dynamic> json) {
    return ActiveCourseModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      progress: json['progress'] ?? 0,
      testsCompleted: json['tests_completed'] ?? 0,
      totalTests: json['total_tests'] ?? 0,
    );
  }
}

class PopularCourseCategoryModel {
  final int id;
  final String name;
  final List<CourseModel> courses;

  PopularCourseCategoryModel({
    required this.id,
    required this.name,
    required this.courses,
  });

  factory PopularCourseCategoryModel.fromJson(Map<String, dynamic> json) {
    return PopularCourseCategoryModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      courses: (json['courses'] as List? ?? [])
          .map((e) => CourseModel.fromJson(e))
          .toList(),
    );
  }
}

class CourseModel {
  final int id;
  final String title;
  final String image;
  final String action;

  CourseModel({
    required this.id,
    required this.title,
    required this.image,
    required this.action,
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    return CourseModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      image: json['image'] ?? '',
      action: json['action'] ?? '',
    );
  }
}

class LiveSessionModel {
  final int id;
  final bool isLive;
  final String title;
  final InstructorModel instructor;
  final SessionDetailsModel sessionDetails;
  final String action;

  LiveSessionModel({
    required this.id,
    required this.isLive,
    required this.title,
    required this.instructor,
    required this.sessionDetails,
    required this.action,
  });

  factory LiveSessionModel.fromJson(Map<String, dynamic> json) {
    return LiveSessionModel(
      id: json['id'] ?? 0,
      isLive: json['is_live'] ?? false,
      title: json['title'] ?? '',
      instructor: InstructorModel.fromJson(json['instructor']),
      sessionDetails: SessionDetailsModel.fromJson(json['session_details']),
      action: json['action'] ?? '',
    );
  }
}

class InstructorModel {
  final String name;

  InstructorModel({required this.name});

  factory InstructorModel.fromJson(Map<String, dynamic> json) {
    return InstructorModel(name: json['name'] ?? '');
  }
}

class SessionDetailsModel {
  final int sessionNumber;
  final String date;
  final String time;

  SessionDetailsModel({
    required this.sessionNumber,
    required this.date,
    required this.time,
  });

  factory SessionDetailsModel.fromJson(Map<String, dynamic> json) {
    return SessionDetailsModel(
      sessionNumber: json['session_number'] ?? 0,
      date: json['date'] ?? '',
      time: json['time'] ?? '',
    );
  }
}

class CommunityModel {
  final int id;
  final String name;
  final int activeMembers;
  final String description;
  final RecentActivityModel recentActivity;
  final String action;

  CommunityModel({
    required this.id,
    required this.name,
    required this.activeMembers,
    required this.description,
    required this.recentActivity,
    required this.action,
  });

  factory CommunityModel.fromJson(Map<String, dynamic> json) {
    return CommunityModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      activeMembers: json['active_members'] ?? 0,
      description: json['description'] ?? '',
      recentActivity: RecentActivityModel.fromJson(json['recent_activity']),
      action: json['action'] ?? '',
    );
  }
}

class RecentActivityModel {
  final int recentPosts;
  final String status;
  final List<RecentMemberModel> recentMembers;

  RecentActivityModel({
    required this.recentPosts,
    required this.status,
    required this.recentMembers,
  });

  factory RecentActivityModel.fromJson(Map<String, dynamic> json) {
    return RecentActivityModel(
      recentPosts: json['recent_posts'] ?? 0,
      status: json['status'] ?? '',
      recentMembers: (json['recent_members'] as List? ?? [])
          .map((e) => RecentMemberModel.fromJson(e))
          .toList(),
    );
  }
}

class RecentMemberModel {
  final int id;
  final String avatar;

  RecentMemberModel({
    required this.id,
    required this.avatar,
  });

  factory RecentMemberModel.fromJson(Map<String, dynamic> json) {
    return RecentMemberModel(
      id: json['id'] ?? 0,
      avatar: json['avatar'] ?? '',
    );
  }
}

class TestimonialModel {
  final int id;
  final LearnerModel learner;
  final String review;
  final bool isActive;

  TestimonialModel({
    required this.id,
    required this.learner,
    required this.review,
    required this.isActive,
  });

  factory TestimonialModel.fromJson(Map<String, dynamic> json) {
    return TestimonialModel(
      id: json['id'] ?? 0,
      learner: LearnerModel.fromJson(json['learner']),
      review: json['review'] ?? '',
      isActive: json['is_active'] ?? false,
    );
  }
}

class LearnerModel {
  final String name;
  final String avatar;

  LearnerModel({
    required this.name,
    required this.avatar,
  });

  factory LearnerModel.fromJson(Map<String, dynamic> json) {
    return LearnerModel(
      name: json['name'] ?? '',
      avatar: json['avatar'] ?? '',
    );
  }
}

class SupportModel {
  final String title;
  final String description;
  final String exampleQuestion;
  final String illustration;
  final List<SupportActionModel> actions;

  SupportModel({
    required this.title,
    required this.description,
    required this.exampleQuestion,
    required this.illustration,
    required this.actions,
  });

  factory SupportModel.fromJson(Map<String, dynamic> json) {
    return SupportModel(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      exampleQuestion: json['example_question'] ?? '',
      illustration: json['illustration'] ?? '',
      actions: (json['actions'] as List? ?? [])
          .map((e) => SupportActionModel.fromJson(e))
          .toList(),
    );
  }
}

class SupportActionModel {
  final String type;
  final String label;
  final String icon;

  SupportActionModel({
    required this.type,
    required this.label,
    required this.icon,
  });

  factory SupportActionModel.fromJson(Map<String, dynamic> json) {
    return SupportActionModel(
      type: json['type'] ?? '',
      label: json['label'] ?? '',
      icon: json['icon'] ?? '',
    );
  }
}


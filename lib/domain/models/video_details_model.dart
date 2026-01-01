class VideoDetailsResponse {
  final VideoSection videos;

  VideoDetailsResponse({required this.videos});

  factory VideoDetailsResponse.fromJson(Map<String, dynamic> json) {
    return VideoDetailsResponse(
      videos: VideoSection.fromJson(json['videos']),
    );
  }
}

class VideoSection {
  final String title;
  final List<VideoItem> videoList;

  VideoSection({required this.title, required this.videoList});

  factory VideoSection.fromJson(Map<String, dynamic> json) {
    var list = json['videos'] as List;
    List<VideoItem> videoListList = list.map((i) => VideoItem.fromJson(i)).toList();

    return VideoSection(
      title: json['title'],
      videoList: videoListList,
    );
  }
}

class VideoItem {
  final int id;
  final String title;
  final String description;
  final String status;
  final String icon;
  final String videoUrl;
  final bool hasPlayButton;

  VideoItem({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.icon,
    required this.videoUrl,
    required this.hasPlayButton,
  });

  factory VideoItem.fromJson(Map<String, dynamic> json) {
    return VideoItem(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      status: json['status'],
      icon: json['icon'],
      videoUrl: json['video_url'],
      hasPlayButton: json['has_play_button'] ?? false,
    );
  }
}

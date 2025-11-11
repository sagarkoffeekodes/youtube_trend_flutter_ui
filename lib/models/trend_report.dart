class TrendReport {
  final String date;
  final String region;
  final int videoCount;
  final String summary;
  final List<String> ideas;
  final List<String> thumbnailHooks;
  final String scriptOutline;
  final List<Map<String, dynamic>> topVideos; // title, channel, views (optional)

  TrendReport({
    required this.date,
    required this.region,
    required this.videoCount,
    required this.summary,
    required this.ideas,
    required this.thumbnailHooks,
    required this.scriptOutline,
    required this.topVideos,
  });

  TrendReport.empty()
      : date = '',
        region = '',
        videoCount = 0,
        summary = '',
        ideas = const [],
        thumbnailHooks = const [],
        scriptOutline = '',
        topVideos = const [];

  TrendReport copyWith({
    String? date,
    String? region,
    int? videoCount,
    String? summary,
    List<String>? ideas,
    List<String>? thumbnailHooks,
    String? scriptOutline,
    List<Map<String, dynamic>>? topVideos,
  }) {
    return TrendReport(
      date: date ?? this.date,
      region: region ?? this.region,
      videoCount: videoCount ?? this.videoCount,
      summary: summary ?? this.summary,
      ideas: ideas ?? this.ideas,
      thumbnailHooks: thumbnailHooks ?? this.thumbnailHooks,
      scriptOutline: scriptOutline ?? this.scriptOutline,
      topVideos: topVideos ?? this.topVideos,
    );
  }
}

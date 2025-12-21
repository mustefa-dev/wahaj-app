class Bundle {
  final String id;
  final String? titleAR;
  final String? titleEN;
  final String? teacherImage;
  final String? teacherName;
  final String subjectNameAR;
  final String subjectNameEN;
  final String favoriteCount;
  final String duration;
  final String lastUpdateDate;
  final String? thumbnailUrl;

  Bundle({
    required this.id,
    this.titleAR,
    this.titleEN,
    required this.teacherName,
    required this.teacherImage,
    required this.subjectNameAR,
    required this.subjectNameEN,
    required this.favoriteCount,
    required this.duration,
    required this.lastUpdateDate,
    this.thumbnailUrl,
  });

  /// Helper to check if teacher name is valid (not null, empty, or literal "null")
  bool get hasValidTeacherName =>
      teacherName != null &&
      teacherName!.isNotEmpty &&
      teacherName!.toLowerCase() != 'null';

  /// Get display title based on locale
  String getTitle(String locale) {
    if (locale == 'ar') {
      return titleAR ?? titleEN ?? '';
    }
    return titleEN ?? titleAR ?? '';
  }

  factory Bundle.fromJson(Map<String, dynamic> json) {
    // Handle teacherName - convert null-like values to actual null
    String? parsedTeacherName = json['teacher_name']?.toString();
    if (parsedTeacherName == 'null' || parsedTeacherName == '') {
      parsedTeacherName = null;
    }

    return Bundle(
      id: json['id']?.toString() ?? '',
      titleAR: json['title_ar'],
      titleEN: json['title_en'],
      teacherImage: json['teacher_image'],
      teacherName: parsedTeacherName,
      subjectNameEN: json['subject_name_en'] ?? '',
      subjectNameAR: json['subject_name_ar'] ?? '',
      favoriteCount: (json['favorite_count'] ?? 0).toString(),
      duration: json['duration'] ?? '0:00',
      lastUpdateDate: json['last_update_date'] ?? '',
      thumbnailUrl: json['thumbnail_url'],
    );
  }
}

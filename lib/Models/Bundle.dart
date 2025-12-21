class Bundle {
  final String id;
  final String? teacherImage;
  final String? teacherName;
  final String subjectNameAR;
  final String subjectNameEN;
  final String favoriteCount;
  final String duration;
  final String lastUpdateDate;

  Bundle({
    required this.id,
    required this.teacherName,
    required this.teacherImage,
    required this.subjectNameAR,
    required this.subjectNameEN,
    required this.favoriteCount,
    required this.duration,
    required this.lastUpdateDate,
  });

  factory Bundle.fromJson(Map<String, dynamic> json) {
    return Bundle(
        id: json['id'].toString(),
        teacherImage: json['teacher_image'],
        teacherName: json['teacher_name'],
        subjectNameEN: json['subject_name_en'],
        subjectNameAR: json['subject_name_ar'],
        favoriteCount: json['favorite_count'].toString(),
        duration: json['duration'],
      lastUpdateDate: json['last_update_date'],
    );
  }

}

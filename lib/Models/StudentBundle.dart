class StudentBundle {
  final String id;
  final String title;
  final String description;
  final String subjectID;
  final String subjectNameAR;
  final String subjectNameEN;
  final String teacherID;
  final String teacherName;
  final String teacherImage;

  StudentBundle(
  {
    required this.id,
    required this.title,
    required this.description,
    required this.subjectID,
    required this.subjectNameEN,
    required this.subjectNameAR,
    required this.teacherImage,
    required this.teacherName,
    required this.teacherID,
  }
      );

  factory StudentBundle.fromJson(Map<String, dynamic> json) {
    return StudentBundle(
      id: json['id'].toString(),
      title: json['title'],
      description: json['description'],
      subjectNameAR: json['subject_name_ar'],
      subjectNameEN: json['subject_name_en'],
      subjectID: json['subject_id'].toString(),
      teacherID: json['teacher_id'].toString(),
      teacherName: json['teacher_name'],
      teacherImage: json['teacher_image'],
    );
  }
}

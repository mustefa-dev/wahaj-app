class Course {
  final String id;
  final String? teacherImage;
  final String? teacherName;
  final String subjectNameAR;
  final String subjectNameEN;
  final String favoriteCount;
  final String duration;
  final String lastUpdateDate;

  Course({
    required this.id,
    required this.teacherName,
    required this.teacherImage,
    required this.subjectNameAR,
    required this.subjectNameEN,
    required this.favoriteCount,
    required this.duration,
    required this.lastUpdateDate,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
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
//
// flutter: [{id: 9, teacher_image: null, teacher_name: null,
// subject_name_ar: Verla Yost,
// subject_name_en: Adeline Boyle IV,
// favorite_count: 705, duration: 11:33:39, last_update_date: 2024-03-19T09:11:24.000000Z}, {id: 6, teacher_image: https://via.placeholder.com/640x480.png/0022ff?text=ex, teacher_name: Verda Labadie, subject_name_ar: Martin Thompson, subject_name_en: Mr. Curt Gibson Jr., favorite_count: 789, duration: 04:45:57, last_update_date: 2024-03-16T14:48:58.000000Z}, {id: 2, teacher_image: https://via.placeholder.com/640x480.png/003355?text=facilis, teacher_name: Clint Luettgen, subject_name_ar: Ned Towne, subject_name_en: Dr. Roberto Bernhard, favorite_count: 234, duration: 16:24:59, last_update_date: 2024-03-16T14:48:57.000000Z}, {id: 3, teacher_image: https://via.placeholder.com/640x480.png/009955?text=aut, teacher_name: Maureen Wintheiser, subject_name_ar: Faustino Howe, subject_name_en: Joshua Schultz V, favorite_count: 837, duration: 19:13:08, last_update_date: 2024-03-16T14:48:5<…>

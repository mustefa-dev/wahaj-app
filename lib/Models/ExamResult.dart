class ExamResultModal {
  final String studentExamID;
  final String studentScore;
  final String examScore;
  final String topicNameAR;
  final String topicNameEN;
  final String chapterNameAR;
  final String chapterNameEN;
  final String subjectNameAR;
  final String subjectNameEN;

  ExamResultModal(
      {required this.studentExamID, required this.studentScore, required this.examScore, required this.topicNameAR, required this.topicNameEN, required this.chapterNameAR,
        required this.chapterNameEN, required this.subjectNameEN, required this.subjectNameAR});

  factory ExamResultModal.fromJson(Map<String, dynamic> json) {
    return ExamResultModal(
      studentExamID: json['student_exam_id'].toString(),
      studentScore: json['student_score'].toString(),
      examScore: json['exam_score'].toString(),
      topicNameEN: json['topic_name_en'],
      topicNameAR: json['topic_name_ar'],
      chapterNameEN: json['chapter_name_en'],
      chapterNameAR: json['chapter_name_ar'],
      subjectNameAR: json['subject_name_ar'],
      subjectNameEN: json['subject_name_en'],
    );
  }
}
class FavoriteFile {
  final String id;
  final String name;
  final String url;
  final String descriptionEN;
  final String descriptionAR;

  FavoriteFile(
      {required this.id,
      required this.name,
      required this.url,
      required this.descriptionEN,
      required this.descriptionAR
      });

  factory FavoriteFile.fromJson(Map<String, dynamic> json) {
    return FavoriteFile(
      id: json['id'].toString(),
      name: json['name'],
      url: json['url'],
      descriptionEN: json['description_en'],
      descriptionAR: json['description_ar'],
    );
  }
}

// [{subject_id: 3, subject_ar_name: إسلامية, subject_en_name: Islamic, files: [], chapters: [
// {chapter_id: 1, chapter_ar_name: أحكام التلاوة, chapter_en_name: Rules of recitation},
// {chapter_id: 2, chapter_ar_name: الوحدة الأولى, chapter_en_name: Unit One},
// {chapter_id: 3, chapter_ar_name: الوحدة الثانية, chapter_en_name: Unit Two},
// {chapter_id: 4, chapter_ar_name: الوحدة الثالثة, chapter_en_name: Unit Three},
// {chapter_id: 5, chapter_ar_name: الوحدة الرابعة, chapter_en_name: Unit Four},
// {chapter_id: 6, chapter_ar_name: الوحدة الخامسة, chapter_en_name: Unit Five}]}]

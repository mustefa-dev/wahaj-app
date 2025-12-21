import 'package:wahaj/Models/Bundle.dart';
import 'package:wahaj/Models/Services.dart';

class Subject {
  final int id;
  final String nameEN;
  final String nameAR;
  final List<Bundle> bundles;

  Subject({
    required this.id,
    required this.nameAR,
    required this.nameEN,
    required this.bundles,
  });

  factory Subject.fromJson(Map<String, dynamic> json) {
    return Subject(
      id: json['subject_id'],
      nameEN: json['name_en'],
      nameAR: json['name_ar'],
      bundles: getBundlesList(json['courses'], json['name_en'], json['name_ar']),
    );
  }
}
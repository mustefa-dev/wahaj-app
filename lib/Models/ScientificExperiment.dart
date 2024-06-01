import 'package:wahaj/Models/IBScientificExperiment.dart';
import 'package:wahaj/Models/Services.dart';

class ScientificExperiment {
  final String id;
  final String nameAR;
  final String nameEN;
  final List<IBScientificExperiment> experiments;

  ScientificExperiment({
    required this.id,
    required this.nameEN,
    required this.nameAR,
    required this.experiments
});

  factory ScientificExperiment.fromJson(Map<String, dynamic> json) {
    return ScientificExperiment(
      id: json['id'].toString(),
      nameAR: json['name_ar'],
      nameEN: json['name_en'],
      experiments: getIBScientificExperimentList(json['ib_scientific_experiments']),
    );
  }

}
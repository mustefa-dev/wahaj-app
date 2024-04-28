class TopThreeModal {
  final int id;
  final String name;
  final String ibPoints;
  final String image;
  final String degree;

  TopThreeModal(
      {required this.id,
      required this.name,
      required this.ibPoints,
      required this.image,
      required this.degree});

  factory TopThreeModal.fromJson(Map<String, dynamic> json) {
    return TopThreeModal(
        id: json['id'],
        name: json['name'],
        ibPoints: json['ib_points'],
        image: "",
        degree: "");
  }
}

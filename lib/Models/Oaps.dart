class OapsModal {
  final String id;
  final String buttonTextEN;
  final String buttonTextAR;
  final String url;
  final String image;
  final String status;
  final String createdAt;
  final String updatedAt;

  OapsModal({
    required this.id,
    required this.buttonTextEN,
    required this.buttonTextAR,
    required this.url,
    required this.image,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory OapsModal.fromJson(Map<String, dynamic> json) {
    return OapsModal(
      id: json['id']?.toString() ?? '',
      buttonTextEN: json['button_text_en'] ?? '',
      buttonTextAR: json['button_text_ar'] ?? '',
      url: json['url'] ?? '',
      image: json['image'] ?? '',
      status: json['status']?.toString() ?? 'active',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }
}
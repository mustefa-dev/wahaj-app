class SubscriptionModal {
  final String id;
  final String nameEN;
  final String nameAR;
  final String descriptionEN;
  final String descriptionAR;
  final List<dynamic> featuresAR;
  final List<dynamic> featuresEN;
  final String price;
  final String discountAmount;
  final String isDiscounted;
  final String expirationDate;
  final String image;
  final String status;

  SubscriptionModal({
    required this.id,
    required this.nameAR,
    required this.nameEN,
    required this.descriptionAR,
    required this.descriptionEN,
    required this.featuresAR,
    required this.featuresEN,
    required this.price,
    required this.discountAmount,
    required this.isDiscounted,
    required this.expirationDate,
    required this.image,
    required this.status,
  });

  factory SubscriptionModal.fromJson(Map<String, dynamic> json) {
    return SubscriptionModal(
      id: json['id'].toString(),
      nameEN: json['name_en'] ?? '',
      nameAR: json['name_ar'] ?? '',
      descriptionEN: json['description_en'] ?? '',
      descriptionAR: json['description_ar'] ?? '',
      featuresAR: json['features']?['ar'] ?? [],
      featuresEN: json['features']?['en'] ?? [],
      price: json['price'].toString(),
      discountAmount: json['discount_amount']?.toString() ?? '0',
      isDiscounted: (json['discount_amount'] != null && json['discount_amount'] > 0) ? 'true' : 'false',
      expirationDate: json['expiration_date'] ?? '',
      image: json['image'] ?? '',
      status: json['status'].toString(),
    );
  }
}
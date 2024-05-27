class SubscriptionModal {
  final String id;
  final String userID;
  final String userName;
  final String subscriptionPackageID;
  final String subscriptionPackageNameAR;
  final String subscriptionPackageNameEN;
  final String? activationCode;
  final String? activationCodeID;
  final String status;
  final String endDate;
  final String startDate;

  SubscriptionModal({
    required this.id,
    required this.userID,
    required this.userName,
    required this.subscriptionPackageID,
    required this.subscriptionPackageNameAR,
    required this.subscriptionPackageNameEN,
    required this.activationCode,
    required this.activationCodeID,
    required this.status,
    required this.endDate,
    required this.startDate,
  });

  factory SubscriptionModal.fromJson(Map<String, dynamic> json) {
    return SubscriptionModal(
      id: json['id'].toString(),
      userID: json['user_id'].toString(),
      userName: json['user_name'],
      subscriptionPackageID: json['subscription_package_id'].toString(),
      subscriptionPackageNameEN: json['subscription_package_name_en'],
      subscriptionPackageNameAR: json['subscription_package_name_ar'],
      activationCode: json['activation_code'],
      activationCodeID: json['activation_code_id'].toString(),
      status: json['status'].toString(),
      endDate: json['end_date'],
      startDate: json['start_date'],
    );
  }
}
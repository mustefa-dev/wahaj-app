import 'package:wahaj/Models/Information.dart';

class BundleSubscription {
  final String id;
  final String subscriptionPackageID;
  final String subscriptionPackageNameEN;
  final String subscriptionPackageNameAR;
  final String status;
  final String startDate;
  final String endDate;
  final List<Information> bundles;

  BundleSubscription({
    required this.id,
    required this.subscriptionPackageNameEN,
    required this.subscriptionPackageNameAR,
    required this.subscriptionPackageID,
    required this.status,
    required this.startDate,
    required this.endDate,
    required this.bundles,
  });

  factory BundleSubscription.fromJson(Map<String, dynamic> json) {
    return BundleSubscription(
        id: json['id'].toString(),
        subscriptionPackageID: json['subscription_package_id'].toString(),
        subscriptionPackageNameAR: json['subscription_package_name_ar'],
        subscriptionPackageNameEN: json['subscription_package_name_en'],
        startDate: json['start_date'],
        endDate: json['end_date'],
        status: json['status'].toString(),
        bundles: (json['courses'] as List<dynamic>).map((element) => Information(id: element['id'].toString(), title: element['title'])).toList()
    );
  }
}

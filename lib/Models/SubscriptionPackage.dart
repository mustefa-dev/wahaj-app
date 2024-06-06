import 'package:wahaj/Models/Pagination.dart';
import 'package:wahaj/Models/Services.dart';
import 'package:wahaj/Models/SubscriptionModal.dart';

class SubscriptionPackage {
  final List<SubscriptionModal> subscriptions;
  final PaginationModal pagination;

  SubscriptionPackage({
    required this.subscriptions,
    required this.pagination
});

  factory SubscriptionPackage.fromJson(SubscriptionPackage? item,Map<String, dynamic> json) {
    return SubscriptionPackage(
      subscriptions: (json['subscriptionPackages'].length > 0) ? getSubscriptionPackage(item, json['subscriptionPackages']) : [],
      pagination: PaginationModal.fromJson(json['pagination']),
    );
  }
}
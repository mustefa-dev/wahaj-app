import 'package:get/get.dart';
import 'package:wahaj/Models/CustomErrorException.dart';
import 'package:wahaj/Models/SubscriptionPackage.dart';
import 'package:wahaj/Services/API/subscriptions.dart';

class SubscriptionsController extends GetxController {
  SubscriptionsAPI subscriptionsAPI = SubscriptionsAPI();
  SubscriptionPackage? subscriptionPackage;

  bool get hasData => (subscriptionPackage != null && subscriptionPackage!.subscriptions.isNotEmpty);
  bool get hasMore => (subscriptionPackage != null && subscriptionPackage!.pagination.currentPage < subscriptionPackage!.pagination.totalPage);

  getSubscriptionList() async {
    if(subscriptionPackage != null && !hasMore) return;

    await subscriptionsAPI.subscriptionsDetails(subscriptionPackage == null ? 1 : (subscriptionPackage!.pagination.currentPage + 1)).then((response) {
      subscriptionPackage = SubscriptionPackage.fromJson(subscriptionPackage, response.data);
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  subscribe(String code, {String? bundleId}) async {
    await subscriptionsAPI.subscribe(code, bundleId: bundleId).then((response) {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

}
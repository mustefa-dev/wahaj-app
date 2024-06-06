import 'package:get/get.dart';
import 'package:wahaj/Models/CustomErrorException.dart';
import 'package:wahaj/Models/SubscriptionModal.dart';
import 'package:wahaj/Models/SubscriptionPackage.dart';
import 'package:wahaj/Services/API/subscriptions.dart';

class SubscriptionsController extends GetxController {
  SubscriptionsAPI subscriptionsAPI = SubscriptionsAPI();
  SubscriptionPackage? subscriptionPackage;

  bool get hasData => (subscriptionPackage != null && subscriptionPackage!.subscriptions.isNotEmpty);
  bool get hasMore => (subscriptionPackage != null && subscriptionPackage!.pagination.currentPage < subscriptionPackage!.pagination.totalPage);

  getSubscriptionList() async {
    if(subscriptionPackage != null) return;

    await subscriptionsAPI.subscriptionsDetails().then((response) {
      subscriptionPackage = SubscriptionPackage.fromJson(subscriptionPackage, response.data);
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  subscribe(String code) async {
    await subscriptionsAPI.subscribe(code).then((response) {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  subscriptionFeature(String id) async {
    await subscriptionsAPI.features(id).then((response) {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

}
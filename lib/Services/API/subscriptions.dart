import 'package:wahaj/Services/API/DIO/client.dart';

class SubscriptionsAPI {
  DioClient dioClient = DioClient();

  Future subscriptions() async {
    return await dioClient.dio.get('subscriptions');
  }

  /// Get subscription packages (paginated)
  Future subscriptionsDetails(int? page) async {
    return await dioClient.dio.get('SubscriptionPackages?status=1&page=$page');
  }

  /// Redeem activation code
  Future subscribe(String code, {String? bundleId}) async {
    return await dioClient.dio.post('orders/activation-codes/redeem', data: {
      'code': code.replaceAll('-', '').replaceAll(' ', ''),
      if (bundleId != null) 'bundleId': bundleId,
    });
  }
}


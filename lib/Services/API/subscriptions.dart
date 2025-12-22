import 'package:wahaj/Services/API/DIO/client.dart';

class SubscriptionsAPI {
  DioClient dioClient = DioClient();

  Future subscriptions() async {
    return await dioClient.dio.get('subscriptions');
  }

  Future subscriptionsDetails(int? page) async {
    return await dioClient.dio.get('subscription-packages?status=1&page=$page');
  }

  Future subscribe(String code, {String? bundleId}) async {
    return await dioClient.dio.post('orders/activation-codes/redeem', data: {
      'code': code.replaceAll('-', '').replaceAll(' ', ''),
      if (bundleId != null) 'bundleId': bundleId,
    });
  }




}


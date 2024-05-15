import 'package:wahaj/Services/API/DIO/client.dart';

class SubscriptionsAPI {
  DioClient dioClient = DioClient();

  Future subscriptions() async {
    return await dioClient.dio.get('subscriptions');
  }

  Future subscriptionsDetails() async {
    return await dioClient.dio.get('subscriptions/index-details');
  }

  Future features(String id) async {
    return await dioClient.dio.get('subscriptions/$id');
  }

  Future subscribe(String code) async {
    return await dioClient.dio.post('subscriptions', data: {
      'activation_code': code.replaceAll('-', '')
    });
  }




}


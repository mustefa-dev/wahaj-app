import 'package:wahaj/Services/API/DIO/client.dart';

class SubscriptionsAPI {
  DioClient dioClient = DioClient();

  Future subscriptions() async {
    return await dioClient.dio.get('subscriptions');
  }

  Future subscriptionsDetails() async {
    return await dioClient.dio.get('subscription-packages?status=1');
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


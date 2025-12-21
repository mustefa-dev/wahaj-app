import 'package:wahaj/Services/API/DIO/client.dart';

class BundlesAPI {
  DioClient dioClient = DioClient();

  Future topRated() async {
    return await dioClient.dio.get('bundles/top-rated');
  }

  Future bundleWithDetails(String id) async {
    return await dioClient.dio.get('bundles/$id/content');
  }

  /// Get bundle mobile detail with subscription status
  Future getMobileDetail(String id) async {
    return await dioClient.dio.get('bundles/$id/mobile-detail');
  }

  Future bundleFavorite(String id) async {
    return await dioClient.dio.post('bundles/$id/toggle-favorite');
  }

  /// Initiate payment for a bundle
  /// paymentMethod: 0=ActivationCode, 1=ZainCash, 6=QiCard, 7=Sadad, 99=Test
  Future initiatePayment(String bundleId, int paymentMethod, {String? phoneNumber, String? activationCode}) async {
    return await dioClient.dio.post('orders/bundle/$bundleId/pay', data: {
      'paymentMethod': paymentMethod,
      if (phoneNumber != null) 'phoneNumber': phoneNumber,
      if (activationCode != null) 'activationCode': activationCode,
    });
  }
}

import 'package:dio/dio.dart';
import 'package:wahaj/Services/API/DIO/client.dart';

class AuthorizationAPI {
  DioClient dioClient = DioClient();

  Future pre_register(String phone, String otp) async {
    return await dioClient.dio.post('pre-register', data: {
      "phone_number": phone,
      "otp": otp
    });
  }

  Future login(
      String phone,
      String password,) async {
    FormData form = FormData();
    form.fields.add(MapEntry('phone_number', phone));
    form.fields.add(MapEntry('password', password));

    return await dioClient.dio.post('login', data: form);
  }

  Future logout(String phone, String otp) async {
    FormData form = FormData();
    form.fields.add(MapEntry('phone_number', phone));
    form.fields.add(MapEntry('otp', otp));

    return await dioClient.dio.post('logout', data: form);
  }

  Future send_whatsapp_otp(String phone) async {
    return await dioClient.dio.post('send-whatsapp-otp', data: {
      "phone_number": phone,
    });
  }

  Future send_sms_otp(String phone) async {
    return await dioClient.dio.post('send-sms-otp', data: {
      "phone_number": phone,
    });
  }

}

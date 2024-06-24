import 'package:dio/dio.dart';
import 'package:wahaj/Services/API/DIO/client.dart';

class AuthorizationAPI {
  DioClient dioClient = DioClient();

  Future pre_register(String phone, String otp) async {
    return await dioClient.dio.post('pre-register', data: {
      "phone_number": replaceArabicNumber(phone),
      "otp": otp
    });
  }

  String replaceArabicNumber(String input) {
    const english = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    const arabic = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];

    for (int i = 0; i < english.length; i++) {
      input = input.replaceAll(arabic[i], english[i]);
    }
    return input;
  }

  Future login(
      String phone,
      String password,) async {
    FormData form = FormData();
    print(phone);
    print(replaceArabicNumber(phone));
    form.fields.add(MapEntry('phone_number', replaceArabicNumber(phone)));
    form.fields.add(MapEntry('password', password));

    return await dioClient.dio.post('login/student', data: form);
  }

  Future logout() async {
    return await dioClient.dio.post('logout', data: {});
  }

  Future send_whatsapp_otp(String phone) async {
    return await dioClient.dio.post('send-whatsapp-otp-register', data: {
      "phone_number": replaceArabicNumber(phone),
    });
  }

  Future send_sms_otp(String phone) async {
    return await dioClient.dio.post('send-sms-otp', data: {
      "phone_number": replaceArabicNumber(phone),
    });
  }

  Future password_send_sms_otp(String phone) async {
    return await dioClient.dio.post('password-reset/send-otp-sms', data: {
      "phone_number": replaceArabicNumber(phone),
    });
  }

  Future password_send_whatsapp_otp(String phone) async {
    return await dioClient.dio.post('password-reset/send-otp-whatsapp', data: {
      "phone_number": replaceArabicNumber(phone),
    });
  }

  Future password_reset_pre(String phone, String otp) async {
    return await dioClient.dio.post('password-reset/pre', data: {
      "phone_number": replaceArabicNumber(phone),
      "otp": otp
    });
  }

  Future update_password(String password) async {
    return await dioClient.dio.post('password-reset/update', data: {
      "password": password,
    });
  }

  Future delete(String reason) async {
    return await dioClient.dio.delete('my-profile/delete');
  }

}

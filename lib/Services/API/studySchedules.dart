import 'package:wahaj/Services/API/DIO/client.dart';

class StudySchedulesAPI {
  DioClient dioClient = DioClient();

  Future studySchedules() async {
    return await dioClient.dio.get('study-schedules');
  }

  Future timeManagements () async {
    return await dioClient.dio.get('time-managements');
  }

}
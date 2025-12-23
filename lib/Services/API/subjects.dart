import 'package:wahaj/Services/API/DIO/client.dart';

class SubjectsAPI {
  DioClient dioClient = DioClient();

  Future subjects() async {
    return await dioClient.dio.get('subjects');
  }

  Future subjectsWithBundles() async {
    return await dioClient.dio.get('subjects/with-courses');
  }

  /// Get subjects by stage ID. If stageId is null, returns all subjects.
  Future subjectsByStage(String? stageId) async {
    if (stageId == null || stageId.isEmpty) {
      return await dioClient.dio.get('subjects/with-courses');
    }
    return await dioClient.dio.get('stages/$stageId/subjects');
  }

  Future favoredVideos(String id) async {
    return await dioClient.dio.get('subjects/$id/favored-videos');
  }

  Future favoredFiles(String id) async {
    return await dioClient.dio.get('subjects/$id/favored-files');
  }

  Future favoredBundles(String id) async {
    return await dioClient.dio.get('subjects/$id/favored-courses');
  }
}
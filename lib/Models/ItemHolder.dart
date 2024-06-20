import 'package:flutter_downloader/flutter_downloader.dart';

class TaskInfo {
  TaskInfo({this.name, this.link, this.thumbnail});

  final String? name;
  final String? link;
  String? thumbnail;

  String? taskId;
  int? progress = 0;
  DownloadTaskStatus? status = DownloadTaskStatus.undefined;
}

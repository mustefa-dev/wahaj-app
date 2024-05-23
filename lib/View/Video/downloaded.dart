import 'dart:isolate';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:get/get.dart';
import 'package:wahaj/Models/ItemHolder.dart';
import 'package:wahaj/View/lecturer/lecturerPage.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';

class DownloadedVideos extends StatefulWidget {
  const DownloadedVideos({super.key});

  @override
  State<DownloadedVideos> createState() => _DownloadedVideosState();
}

class _DownloadedVideosState extends State<DownloadedVideos> {
  List<TaskInfo> _tasks = [];
  List<ItemHolder> _items = [];
  final ReceivePort _port = ReceivePort();

  @override
  void initState() {
    super.initState();

    _bindBackgroundIsolate();

    FlutterDownloader.registerCallback(downloadCallback, step: 1);

    _prepare();
  }

  @override
  void dispose() {
    _unbindBackgroundIsolate();
    super.dispose();
  }

  void _bindBackgroundIsolate() {
    final isSuccess = IsolateNameServer.registerPortWithName(
      _port.sendPort,
      'downloader_send_port',
    );
    if (!isSuccess) {
      _unbindBackgroundIsolate();
      _bindBackgroundIsolate();
      return;
    }
    _port.listen((dynamic data) {
      final taskId = (data as List<dynamic>)[0] as String;
      final status = DownloadTaskStatus.fromInt(data[1] as int);
      final progress = data[2] as int;

      print(
        'Callback on UI isolate: '
            'task ($taskId) is in status ($status) and process ($progress)',
      );
    });
  }

  void _unbindBackgroundIsolate() {
    IsolateNameServer.removePortNameMapping('downloader_send_port');
  }

  @pragma('vm:entry-point')
  static void downloadCallback(
      String id,
      int status,
      int progress,
      ) {
    print(
      'Callback on background isolate: '
          'task ($id) is in status ($status) and process ($progress)',
    );

    IsolateNameServer.lookupPortByName('downloader_send_port')
        ?.send([id, status, progress]);
  }


  _openDownloadedFile(TaskInfo? task) {
    if (task == null || task.link == null) {
      return;
    }

    Navigator.push(context, MaterialPageRoute(builder: (builder) => LecturerPage(url: task!.link!)));
  }

  Future<void> _prepare() async {
    final tasks = await FlutterDownloader.loadTasks();

    if (tasks == null) {
      print('No tasks were retrieved from the database.');
      return;
    }

    _tasks = [];
    _items = [];

    for (final task in tasks) {
      TaskInfo info = TaskInfo(name: task.filename, link: task.url);
    _tasks.add(TaskInfo(name: task.filename, link: task.url));
    _items.add(ItemHolder(name: task.filename, task: info));

      for (final info in _tasks) {
        if (info.link == task.url) {
          info
            ..taskId = task.taskId
            ..status = task.status
            ..progress = task.progress;
        }
      }
    }

    setState(() {

    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(50),
        child: CustomAppBar(title: 'download'),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        children: _items.map((item) => Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          margin: const EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
          ),
          child: GestureDetector(
            onTap: () {
              _openDownloadedFile(item.task);
            },
            child: Row(
              children: [
                Padding(
                  padding: EdgeInsets.only(
                      left: Get.locale!.languageCode == 'ar'
                          ? 8.0
                          : 0,
                      right: Get.locale!.languageCode == 'en'
                          ? 8.0
                          : 0),
                  child: CircleAvatar(
                    radius: 25,
                    child: Image.asset(
                        "assets/images/review-bg.png"),
                  ),
                ),
                if(item.name != null) Expanded(
                  child: Text(
                    item.name!,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                    style: Theme.of(context)
                        .textTheme
                        .displaySmall,
                  ),
                ),
              ],
            ),
          ),
        )).toList(),
      ),
    );
  }
}

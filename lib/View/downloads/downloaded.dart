import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Services/permission.dart';
import 'package:wahaj/View/downloads/pages/video.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';
import 'package:wahaj/View/widget/custom/noData.dart';

class DownloadedScreen extends StatefulWidget {
  const DownloadedScreen({super.key});

  @override
  State<DownloadedScreen> createState() => _DownloadedScreenState();
}

class _DownloadedScreenState extends State<DownloadedScreen> {
  final List<DownloadTask> _items = [];
  bool delete = false;

  @override
  void initState() {
    requestStoragePermissions();

    FlutterDownloader.registerCallback(downloadCallback, step: 1);

    _prepare();
    super.initState();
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

  Future<void> _prepare() async {
    final tasks = await FlutterDownloader.loadTasks();

    if (tasks == null) {
      print('No tasks were retrieved from the database.');
      return;
    }

    for (final task in tasks) {
      _items.add(task);
    }
    setState(() {});
  }

  Future<void> _delete(String? id) async {
    await FlutterDownloader.remove(
      taskId: id!,
      shouldDeleteContent: true,
    );
    _items.removeWhere((element) => element.taskId == id);
    setState(() {
      delete = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(50),
        child: CustomAppBar(
          title: "download",
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        child: _items.isEmpty ? const NoDataErrorException() : Column(
            children: _items
                .map((item) => GestureDetector(
                      onTap: () async {
                        // await _openDownloadedFile(item.savedDir + "/" + item.filename!);
                        Navigator.push(context, MaterialPageRoute(builder: (builder) => ViewDownloadedVideo(url: "${item.savedDir}/${item.filename!}")));
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        margin: const EdgeInsets.only(bottom: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  Padding(
                                      padding: EdgeInsets.only(
                                          left: Get.locale!.languageCode == 'ar'
                                              ? 8.0
                                              : 0,
                                          right:
                                              Get.locale!.languageCode == 'en'
                                                  ? 8.0
                                                  : 0),
                                      child: Container(
                                        width: 42,
                                        height: 42,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            image: const DecorationImage(
                                                    image: AssetImage(
                                                        "assets/images/review-bg.png"),
                                                    fit: BoxFit.fill)),
                                      )),
                                  if (item.filename != null)
                                    Expanded(
                                      child: Text(
                                        item.filename!.replaceAll('_', ' '),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            GestureDetector(
                              onTap: () async {
                                setState(() {
                                  delete = true;
                                });
                                await _delete(item.taskId);
                              },
                              child: delete
                                  ? const Center(
                                      child:
                                          CircularProgressIndicator.adaptive())
                                  : Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 5, horizontal: 10),
                                      margin: const EdgeInsets.symmetric(horizontal: 5),
                                      decoration: BoxDecoration(
                                          color:
                                              Theme.of(context).disabledColor,
                                          borderRadius:
                                              BorderRadius.circular(16)),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          SvgPicture.asset(
                                            "assets/svg/close.svg",
                                            width: 14,
                                            height: 14,
                                          ),
                                          const SizedBox(
                                            width: 4,
                                          ),
                                          Text(
                                            "delete".tr,
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall!
                                                .copyWith(fontSize: 14),
                                          )
                                        ],
                                      ),
                                    ),
                            ),
                          ],
                        ),
                      ),
                    ))
                .toList()),
      ),
    );
  }
}

import 'dart:io' show Directory, Platform;
import 'dart:isolate';
import 'dart:ui';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:video_player/video_player.dart';
import 'package:wahaj/Controller/CoursesController.dart';
import 'package:wahaj/Controller/FavoriteController.dart';
import 'package:wahaj/Controller/VideoController.dart';
import 'package:wahaj/Models/CourseVideo.dart';
import 'package:wahaj/Models/ItemHolder.dart';
import 'package:wahaj/View/Video/widget/toolbar.dart';
import 'package:wahaj/View/lecturer/widget/attachments.dart';
import 'package:wahaj/View/lecturer/widget/comments.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';
import 'package:wahaj/View/widget/custom/customTabBar.dart';
import 'package:wahaj/View/widget/custom/noData.dart';

class LecturerPage extends StatefulWidget with WidgetsBindingObserver {
  final TargetPlatform? platform;
  final String id;
  final bool? hasExam;
  const LecturerPage(
      {super.key, required this.platform, required this.id, this.hasExam});

  @override
  _LecturerPageState createState() => _LecturerPageState();
}

class _LecturerPageState extends State<LecturerPage> {
  final VideoController videoController = Get.find();
  final CoursesController coursesController = Get.find();
  final FavoriteController favoriteController = Get.find();
  late VideoPlayerController _controller;

  Future? _future;
  CourseVideo? video;
  bool showControl = true;
  bool showExam = true;
  bool loading = false;

  TaskInfo? _task;
  late ItemHolder _item;
  bool? _showContent;
  late bool _permissionReady;
  late String _localPath;
  final ReceivePort _port = ReceivePort();

  bool get isDownloaded => (_task != null &&
      _task!.progress != null &&
      _task!.progress! > 0 &&
      _task!.progress! < 100);
  bool get completed => (_task != null &&
      _task!.status != null &&
      _task!.status == DownloadTaskStatus.complete);
  bool get retry => (_task != null &&
      _task!.status != null &&
      _task!.status == DownloadTaskStatus.failed);
  bool get resume => (_task != null &&
      _task!.status != null &&
      _task!.status == DownloadTaskStatus.paused);
  bool get pending => (_task != null &&
      _task!.status != null &&
      _task!.status == DownloadTaskStatus.enqueued);

  getVideoDetails() async =>
      await videoController.video(widget.id).then((value) {
        video = value;

        _controller = VideoPlayerController.networkUrl(
          Uri.parse(
              "https://test.wepback.com/videos/NNaj8TnlDfqq0H5dOHd9/master.m3u8"),
          videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true),
        );

        _controller.addListener(() {
          setState(() {});
        });
        _controller.setLooping(true);
        _controller.initialize();

        setState(() {});

        _bindBackgroundIsolate();

        FlutterDownloader.registerCallback(downloadCallback, step: 1);

        _showContent = false;
        _permissionReady = false;

        _prepare();
      });

  @override
  void initState() {
    super.initState();

    _future = getVideoDetails();
  }

  @override
  void dispose() {
    _controller.dispose();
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

      if (_task != null) {
        setState(() {
          _task!
            ..status = status
            ..progress = progress;
        });
      }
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

  Widget _buildNoPermissionWarning() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              'Grant storage permission to continue',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.blueGrey, fontSize: 18),
            ),
          ),
          const SizedBox(height: 32),
          TextButton(
            onPressed: _retryRequestPermission,
            child: const Text(
              'Retry',
              style: TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _retryRequestPermission() async {
    final hasGranted = await _checkPermission();

    if (hasGranted) {
      await _prepareSaveDir();
    }

    setState(() {
      _permissionReady = hasGranted;
    });
  }

  Future<void> _requestDownload() async {
    _task!.taskId = await FlutterDownloader.enqueue(
      url: _task!.link!,
      fileName: video!.title,
      headers: {'auth': 'test_for_sql_encoding'},
      savedDir: _localPath,
    );
  }

  Future<void> _pauseDownload() async {
    await FlutterDownloader.pause(taskId: _task!.taskId!);
  }

  Future<void> _resumeDownload() async {
    final newTaskId = await FlutterDownloader.resume(taskId: _task!.taskId!);
    _task!.taskId = newTaskId;
  }

  Future<void> _retryDownload() async {
    final newTaskId = await FlutterDownloader.retry(taskId: _task!.taskId!);
    _task!.taskId = newTaskId;
  }

  Future<void> _delete() async {
    await FlutterDownloader.remove(
      taskId: _task!.taskId!,
      shouldDeleteContent: true,
    );
    await _prepare();
    setState(() {});
  }

  Future<bool> _checkPermission() async {
    if (Platform.isIOS) {
      return true;
    }

    if (Platform.isAndroid) {
      final info = await DeviceInfoPlugin().androidInfo;
      if (info.version.sdkInt > 28) {
        return true;
      }

      final status = await Permission.storage.status;
      if (status == PermissionStatus.granted) {
        return true;
      }

      final result = await Permission.storage.request();
      return result == PermissionStatus.granted;
    }

    throw StateError('unknown platform');
  }

  Future<void> _prepare() async {
    final tasks = await FlutterDownloader.loadTasks();

    if (tasks == null) {
      print('No tasks were retrieved from the database.');
      return;
    }

    _task = TaskInfo(
        name: video!.title,
        link:
            "https://test.wepback.com/videos/NNaj8TnlDfqq0H5dOHd9/master.m3u8");
    _item = ItemHolder(name: 'Elephant Dream', task: _task!);

    for (final task in tasks) {
      final info = _task;
      if (info!.link == task.url) {
        info
          ..taskId = task.taskId
          ..status = task.status
          ..progress = task.progress;
      }
    }

    _permissionReady = await _checkPermission();
    if (_permissionReady) {
      await _prepareSaveDir();
    }

    setState(() {
      _showContent = true;
    });
  }

  Future<void> _prepareSaveDir() async {
    _localPath = (await _getSavedDir())!;
    final savedDir = Directory(_localPath);
    if (!savedDir.existsSync()) {
      await savedDir.create();
    }
  }

  Future<String?> _getSavedDir() async {
    String? externalStorageDirPath;
    externalStorageDirPath = widget.platform == Platform.isAndroid
        ? (await getExternalStorageDirectory())!.absolute.path
        : (await getApplicationDocumentsDirectory()).absolute.path;

    return externalStorageDirPath;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(50),
        child: CustomAppBar(
          title: video == null ? "" : video!.title,
        ),
      ),
      body: FutureBuilder(
          future: _future,
          builder: (ctx, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting ||
                (_showContent == null || _showContent != true)) {
              return const Center(
                child: CircularProgressIndicator.adaptive(),
              );
            } else if (snapshot.hasError) {
              return const NoDataErrorException();
            }
            return _permissionReady
                ? SingleChildScrollView(
                    child: Column(
                      children: [
                        SizedBox(
                            height: 240,
                            width: MediaQuery.of(context).size.width,
                            child: _controller.value.isInitialized
                                ? GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        showControl = !showControl;
                                      });
                                    },
                                    child: AspectRatio(
                                      aspectRatio:
                                          _controller.value.aspectRatio,
                                      child: Stack(
                                        fit: StackFit.expand,
                                        children: [
                                          VideoPlayer(_controller),
                                          if (showControl)
                                            Positioned(
                                              left: 0,
                                              right: 0,
                                              bottom: 0,
                                              top: 0,
                                              child: Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  GestureDetector(
                                                    onTap: () {
                                                      Duration currentPosition =
                                                          _controller
                                                              .value.position;
                                                      Duration targetPosition =
                                                          currentPosition -
                                                              const Duration(
                                                                  seconds: 10);
                                                      _controller.seekTo(
                                                          targetPosition);
                                                      _controller.play();
                                                      setState(() {});
                                                    },
                                                    child: Container(
                                                      width: 32,
                                                      height: 32,
                                                      padding:
                                                          const EdgeInsets.all(
                                                              4),
                                                      decoration:
                                                          const BoxDecoration(
                                                              shape: BoxShape
                                                                  .circle,
                                                              color: Colors
                                                                  .white38),
                                                      child: SvgPicture.asset(
                                                          "assets/svg/backward_10s.svg"),
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      setState(() {
                                                        _controller
                                                                .value.isPlaying
                                                            ? _controller
                                                                .pause()
                                                            : _controller
                                                                .play();
                                                      });
                                                    },
                                                    child: Container(
                                                      width: 56,
                                                      height: 56,
                                                      padding:
                                                          const EdgeInsets.all(
                                                              16),
                                                      margin: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 16),
                                                      decoration:
                                                          const BoxDecoration(
                                                              shape: BoxShape
                                                                  .circle,
                                                              color: Colors
                                                                  .white38),
                                                      child: SvgPicture.asset(
                                                        "assets/svg/${_controller.value.isPlaying ? 'pause' : 'play'}.svg",
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      Duration currentPosition =
                                                          _controller
                                                              .value.position;
                                                      Duration targetPosition =
                                                          currentPosition +
                                                              const Duration(
                                                                  seconds: 10);
                                                      _controller.seekTo(
                                                          targetPosition);
                                                      _controller.play();
                                                      setState(() {});
                                                    },
                                                    child: Container(
                                                      width: 32,
                                                      height: 32,
                                                      padding:
                                                          const EdgeInsets.all(
                                                              4),
                                                      decoration:
                                                          const BoxDecoration(
                                                              shape: BoxShape
                                                                  .circle,
                                                              color: Colors
                                                                  .white38),
                                                      child: SvgPicture.asset(
                                                          "assets/svg/forward_10s.svg"),
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                          VideoToolBar(
                                              title: video!.title,
                                              description:
                                                  Get.locale!.languageCode ==
                                                          'ar'
                                                      ? video!.descriptionAR
                                                      : video!.descriptionEN,
                                              controller: _controller,
                                              collapse: false,
                                              url:
                                                  "https://test.wepback.com/videos/NNaj8TnlDfqq0H5dOHd9/master.m3u8",
                                              update: () {
                                                setState(() {});
                                              })
                                        ],
                                      ),
                                    ),
                                  )
                                : const Center(
                                    child:
                                        CircularProgressIndicator.adaptive())),
                        const SizedBox(
                          height: 16,
                        ),
                        Stack(
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          SizedBox(
                                            height: 15,
                                            child: VerticalDivider(
                                              color: Theme.of(context)
                                                  .primaryColor,
                                              width: 15,
                                              thickness: 2,
                                            ),
                                          ),
                                          Text(
                                            "description".tr,
                                            style: Theme.of(context)
                                                .textTheme
                                                .headlineMedium,
                                          )
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          GestureDetector(
                                            onTap: () async {
                                              setState(() {
                                                loading = true;
                                              });

                                              await favoriteController
                                                  .makeVideoFavorite(widget.id)
                                                  .then((value) {
                                                    setState(() {
                                                      video!.likeCount = value[
                                                              'Favorite Count']
                                                          .toString();
                                                    });
                                                  })
                                                  .catchError((e) {})
                                                  .whenComplete(() {
                                                    setState(() {
                                                      loading = false;
                                                    });
                                                  });
                                            },
                                            child: loading
                                                ? const Center(
                                                    child:
                                                        CircularProgressIndicator
                                                            .adaptive(),
                                                  )
                                                : Container(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        vertical: 5,
                                                        horizontal: 10),
                                                    decoration: BoxDecoration(
                                                        color: Theme.of(context)
                                                            .disabledColor,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(16)),
                                                    child: Row(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .end,
                                                      children: [
                                                        SvgPicture.asset(
                                                          "assets/svg/heart2.svg",
                                                          width: 18,
                                                          height: 18,
                                                        ),
                                                        const SizedBox(
                                                          width: 4,
                                                        ),
                                                        Text(
                                                          video!.likeCount,
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .displaySmall!
                                                                  .copyWith(
                                                                      fontSize:
                                                                          14),
                                                        )
                                                      ],
                                                    ),
                                                  ),
                                          ),
                                          const SizedBox(
                                            width: 8,
                                          ),
                                          GestureDetector(
                                            onTap: () async {
                                              if (_task!.status ==
                                                  DownloadTaskStatus
                                                      .undefined) {
                                                _requestDownload();
                                              } else if (_task!.status ==
                                                  DownloadTaskStatus.running) {
                                                _pauseDownload();
                                              } else if (_task!.status ==
                                                  DownloadTaskStatus.paused) {
                                                _resumeDownload();
                                              } else if (_task!.status ==
                                                      DownloadTaskStatus
                                                          .complete ||
                                                  _task!.status ==
                                                      DownloadTaskStatus
                                                          .canceled) {
                                                _delete();
                                              } else if (_task!.status ==
                                                  DownloadTaskStatus.failed) {
                                                _retryDownload();
                                              }
                                            },
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 5,
                                                      horizontal: 10),
                                              decoration: BoxDecoration(
                                                  color: Theme.of(context)
                                                      .disabledColor,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          16)),
                                              child: Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                children: [
                                                  if (!pending)
                                                    SvgPicture.asset(
                                                      "assets/svg/${completed ? 'checkmark' : isDownloaded ? 'pause' : retry ? 'refresh' : resume ? 'play' : 'arrow_down'}.svg",
                                                      color: Colors.black54,
                                                      width: 18,
                                                      height: 18,
                                                    ),
                                                  const SizedBox(
                                                    width: 4,
                                                  ),
                                                  Text(
                                                    (pending
                                                            ? 'pending'
                                                            : completed
                                                                ? 'Downloaded'
                                                                : isDownloaded
                                                                    ? '${_task!.progress!}% '
                                                                    : retry
                                                                        ? 'failed'
                                                                        : resume
                                                                            ? 'resume'
                                                                            : 'download')
                                                        .tr,
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .displaySmall!
                                                        .copyWith(fontSize: 14),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          )
                                        ],
                                      )
                                    ],
                                  ),
                                  if (coursesController.courseDetails != null)
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 16.0),
                                      child: Text.rich(
                                        TextSpan(
                                          children: [
                                            TextSpan(
                                              text: Get.locale!.languageCode ==
                                                      'ar'
                                                  ? video!.descriptionAR
                                                  : video!.descriptionEN,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall,
                                            ),
                                            // TextSpan(
                                            //   text: "more".tr,
                                            //   style: Theme.of(context).textTheme.displaySmall,
                                            // ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  const SizedBox(
                                    height: 18,
                                  ),
                                  CustomTabBar(
                                    tabs: const ["comments", "attachment"],
                                    children: [
                                      LecturerCommentsWidget(
                                        comments: video!.comments,
                                        videoID: video!.id,
                                        totalCount:
                                            (video!.pagination.totalPage *
                                                video!.pagination.perPage),
                                      ),
                                      LecturerAttachmentsWidget(
                                        files: video!.files,
                                      )
                                    ],
                                  )
                                ],
                              ),
                            ),
                            if (widget.hasExam == true && showExam)
                              Positioned(
                                top: 0,
                                right: 0,
                                left: 0,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 12, horizontal: 14),
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 12),
                                  decoration: BoxDecoration(
                                      color: Theme.of(context).cardColor,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                          width: 1,
                                          color: Colors.grey.shade300)),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Row(
                                              children: [
                                                Container(
                                                  width: 40,
                                                  height: 40,
                                                  padding:
                                                      const EdgeInsets.all(11),
                                                  decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              14),
                                                      color: Theme.of(context)
                                                          .primaryColor
                                                          .withOpacity(0.1)),
                                                  child: SvgPicture.asset(
                                                      "assets/svg/watch2.svg"),
                                                ),
                                                const SizedBox(
                                                  width: 10,
                                                ),
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        "videoTest".tr,
                                                        style: Theme.of(context)
                                                            .textTheme
                                                            .displaySmall,
                                                      ),
                                                      const SizedBox(
                                                        height: 5,
                                                      ),
                                                      Text(
                                                        "videoTestDesc".tr,
                                                        style: Theme.of(context)
                                                            .textTheme
                                                            .displaySmall,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap: () {
                                              setState(() {
                                                showExam = false;
                                              });
                                            },
                                            child: Container(
                                                width: 35,
                                                height: 35,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            16),
                                                    border: Border.all(
                                                        width: 1,
                                                        color: Colors
                                                            .grey.shade300)),
                                                child: const Icon(
                                                  Icons.close,
                                                  size: 18,
                                                )),
                                          ),
                                        ],
                                      ),
                                      Container(
                                        alignment: Alignment.center,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8, vertical: 6),
                                        margin: const EdgeInsets.symmetric(
                                            vertical: 16),
                                        decoration: BoxDecoration(
                                            color: Theme.of(context)
                                                .primaryColor
                                                .withOpacity(0.05),
                                            borderRadius:
                                                BorderRadius.circular(18),
                                            border: Border.all(
                                                width: 1,
                                                color: Theme.of(context)
                                                    .primaryColor)),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              "startTest".tr,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .headlineSmall!
                                                  .copyWith(
                                                      fontWeight:
                                                          FontWeight.normal),
                                            ),
                                            const SizedBox(
                                              width: 5,
                                            ),
                                            Icon(
                                              Icons.arrow_forward,
                                              size: 18,
                                              color: Theme.of(context)
                                                  .primaryColor,
                                            )
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              )
                          ],
                        ),
                      ],
                    ),
                  )
                : _buildNoPermissionWarning();
          }),
    );
  }
}

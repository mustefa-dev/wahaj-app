import 'dart:io' show Directory, Platform;
import 'dart:isolate';
import 'dart:ui';
import 'package:chewie/chewie.dart';
import 'package:video_player/video_player.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wahaj/Controller/BundlesController.dart';
import 'package:wahaj/Controller/VideoController.dart';
import 'package:wahaj/Models/BundleVideo.dart';
import 'package:wahaj/Models/ItemHolder.dart';
import 'package:wahaj/View/favorite/widget/favorite.dart';
import 'package:wahaj/View/favorite/widget/like.dart';
import 'package:wahaj/View/lecturer/widget/attachments.dart';
import 'package:wahaj/View/lecturer/widget/comments.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';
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

class _LecturerPageState extends State<LecturerPage> with SingleTickerProviderStateMixin {
  final VideoController videoController = Get.find();
  final BundlesController bundlesController = Get.find();
  VideoPlayerController? _videoPlayerController;
  ChewieController? _chewieController;
  Future? _future;
  BundleVideo? video;
  bool showExam = true;
  late TabController _tabController;

  TaskInfo? _task;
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

  getVideoDetails() async {
    video = await videoController.video(widget.id);

    _showContent = true;
    _permissionReady = true;

    // All of these run in background - don't block
    _initVideoPlayer();
    _initDownloader();
  }

  Future<void> _initDownloader() async {
    try {
      _bindBackgroundIsolate();
      FlutterDownloader.registerCallback(downloadCallback, step: 1);
      await _prepare();
    } catch (e) {
      debugPrint('Downloader init error: $e');
    }
  }

  Future<void> _initVideoPlayer() async {
    try {
      _videoPlayerController = VideoPlayerController.networkUrl(
        Uri.parse(video!.url),
      );
      await _videoPlayerController!.initialize();
      _chewieController = ChewieController(
        videoPlayerController: _videoPlayerController!,
        aspectRatio: 16 / 9,
        autoPlay: false,
        looping: false,
        allowFullScreen: true,
        allowMuting: true,
        showControls: true,
      );
      if (mounted) setState(() {});
    } catch (e) {
      debugPrint('Video init error: $e');
    }
  }

  @override
  void initState() {
    _tabController = TabController(length: 3, vsync: this);
    _future = getVideoDetails();
    super.initState();
  }

  @override
  void dispose() {
    _videoPlayerController?.dispose();
    _chewieController?.dispose();
    _tabController.dispose();
    SystemChrome.setPreferredOrientations(
        [DeviceOrientation.portraitDown, DeviceOrientation.portraitUp]);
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
      final _ = (data as List<dynamic>)[0] as String; // taskId - unused
      final status = DownloadTaskStatus.fromInt(data[1] as int);
      final progress = data[2] as int;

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
            child: Text(
              'retry'.tr,
              style: const TextStyle(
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
      fileName: "${video!.title}-${video!.thumbnailPath}",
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
    try {
      final tasks = await FlutterDownloader.loadTasks();

      _task = TaskInfo(
          name: video!.title, link: video!.url, thumbnail: video!.thumbnailPath);

      if (tasks != null) {
        for (final task in tasks) {
          final info = _task;
          if (info!.link == task.url) {
            info
              ..taskId = task.taskId
              ..status = task.status
              ..progress = task.progress;
          }
        }
      }

      _permissionReady = await _checkPermission();
      if (_permissionReady) {
        await _prepareSaveDir();
      }
    } catch (e) {
      debugPrint('Prepare error: $e');
      _permissionReady = true; // Allow content to show
    }

    if (mounted) {
      setState(() {
        _showContent = true;
      });
    }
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
    externalStorageDirPath = Platform.isAndroid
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
                ? _buildContent()
                : _buildNoPermissionWarning();
          }),
    );
  }

  Widget _buildContent() {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Video Player
          AspectRatio(
            aspectRatio: 16 / 9,
            child: _chewieController != null
                ? Chewie(controller: _chewieController!)
                : const Center(child: CircularProgressIndicator()),
          ),

          // Video Info & Actions
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title and Actions Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            video!.title,
                            style: Theme.of(context).textTheme.displaySmall,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            video!.duration,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    // Actions
                    Row(
                      children: [
                        LikeVideoWidget(
                          id: video!.id,
                          likeCount: video!.likeCount,
                          isLiked: video!.isLiked == "true",
                          update: (value) {
                            setState(() {
                              video!.likeCount = value['likeCount'].toString();
                              video!.isLiked = (value['isLiked'] ?? false).toString();
                            });
                          },
                        ),
                        const SizedBox(width: 8),
                        FavoriteVideoWidget(
                          favoriteCount: video!.favoriteCount,
                          id: video!.id,
                          isFavorite: (video!.isFavorite == "1"),
                          update: (value) {
                            setState(() {
                              video!.favoriteCount = value['Favorite Count'].toString();
                              if (video!.isFavorite == "0") {
                                video!.isFavorite = "1";
                              } else {
                                video!.isFavorite = "0";
                              }
                            });
                          },
                        ),
                        const SizedBox(width: 8),
                        _buildDownloadButton(),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Tab Bar
                Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).brightness == Brightness.light
                        ? Theme.of(context).disabledColor
                        : Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: TabBar(
                    controller: _tabController,
                    indicator: BoxDecoration(
                      color: Theme.of(context).primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    labelColor: Theme.of(context).primaryColor,
                    unselectedLabelColor: Colors.grey.shade600,
                    labelStyle: Theme.of(context).textTheme.headlineSmall!.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    unselectedLabelStyle: Theme.of(context).textTheme.headlineSmall!.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
                    dividerColor: Colors.transparent,
                    tabs: [
                      Tab(text: "description".tr),
                      Tab(text: "download".tr),
                      Tab(text: "attachment".tr),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Tab Content
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.5,
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      _buildDescriptionTab(),
                      _buildDownloadTab(),
                      _buildAttachmentsTab(),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Exam Prompt
          if (widget.hasExam == true && showExam) _buildExamPrompt(),
        ],
      ),
    );
  }

  Widget _buildDownloadButton() {
    return GestureDetector(
      onTap: () async {
        if (_task!.status == DownloadTaskStatus.undefined) {
          _requestDownload();
        } else if (_task!.status == DownloadTaskStatus.running) {
          _pauseDownload();
        } else if (_task!.status == DownloadTaskStatus.paused) {
          _resumeDownload();
        } else if (_task!.status == DownloadTaskStatus.complete ||
            _task!.status == DownloadTaskStatus.canceled) {
          _delete();
        } else if (_task!.status == DownloadTaskStatus.failed) {
          _retryDownload();
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
        decoration: BoxDecoration(
          color: Theme.of(context).disabledColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (!pending)
              SvgPicture.asset(
                "assets/svg/${completed ? 'checkmark' : isDownloaded ? 'pause' : retry ? 'refresh' : resume ? 'play' : 'arrow_down'}.svg",
                colorFilter: ColorFilter.mode(
                  Theme.of(context).brightness == Brightness.light
                      ? Colors.black
                      : Colors.grey,
                  BlendMode.srcIn,
                ),
                width: 18,
                height: 18,
              ),
            const SizedBox(width: 4),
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
              style: Theme.of(context).textTheme.displaySmall!.copyWith(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDescriptionTab() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Description
          if (bundlesController.bundleDetails != null)
            Text(
              Get.locale!.languageCode == 'ar'
                  ? video!.descriptionAR
                  : video!.descriptionEN,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          const SizedBox(height: 24),

          // Comments Section Header
          Row(
            children: [
              SvgPicture.asset(
                "assets/svg/chat.svg",
                width: 20,
                height: 20,
              ),
              const SizedBox(width: 8),
              Text(
                "comments".tr,
                style: Theme.of(context).textTheme.displaySmall,
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Comments
          LecturerCommentsWidget(id: video!.id),
        ],
      ),
    );
  }

  Widget _buildDownloadTab() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "downloadVideo".tr,
            style: Theme.of(context).textTheme.displaySmall,
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: SvgPicture.asset(
                    "assets/svg/video.svg",
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                      Theme.of(context).primaryColor,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        video!.title,
                        style: Theme.of(context).textTheme.displaySmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        video!.duration,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                _buildDownloadButton(),
              ],
            ),
          ),
          const SizedBox(height: 200),
        ],
      ),
    );
  }

  Widget _buildAttachmentsTab() {
    return LecturerAttachmentsWidget(files: video!.files);
  }

  Widget _buildExamPrompt() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(width: 1, color: Colors.grey.shade300),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      padding: const EdgeInsets.all(11),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: Theme.of(context).primaryColor.withOpacity(0.1),
                      ),
                      child: SvgPicture.asset("assets/svg/watch2.svg"),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "videoTest".tr,
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                          const SizedBox(height: 5),
                          Text(
                            "videoTestDesc".tr,
                            style: Theme.of(context).textTheme.displaySmall,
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
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(width: 1, color: Colors.grey.shade300),
                  ),
                  child: const Icon(Icons.close, size: 18),
                ),
              ),
            ],
          ),
          Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            margin: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor.withOpacity(0.05),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(width: 1, color: Theme.of(context).primaryColor),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "startTest".tr,
                  style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                    fontWeight: FontWeight.normal,
                  ),
                ),
                const SizedBox(width: 5),
                Icon(
                  Icons.arrow_forward,
                  size: 18,
                  color: Theme.of(context).primaryColor,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

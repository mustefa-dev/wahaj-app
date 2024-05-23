import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:video_player/video_player.dart';
import 'package:wahaj/Controller/VideoController.dart';
import 'package:wahaj/View/Video/videoScreen.dart';

class VideoPlayerWidget extends StatefulWidget {
  final String url;
  const VideoPlayerWidget({super.key, required this.url});

  @override
  State<VideoPlayerWidget> createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  final VideoController videoController = Get.find();
  late VideoPlayerController _controller;
  Future? _future;

  // getVideo() async => await videoController.video(widget.id).whenComplete(() {
        // _controller = VideoPlayerController.networkUrl(Uri.parse(
        //     'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4'))
        //   ..initialize().then((_) {
        //     setState(() {});
        //   });
        //
        // _controller.setLooping(true);
        // _controller.play();
      // });

  // https://ebtikar.maram.iq/videos/TfCAeZ5PHrZiaN91GUPp/manifest.mpd -> HLS
  // https://ebtikar.maram.iq/videos/TfCAeZ5PHrZiaN91GUPp/master.m3u8 -> Dash

  @override
  void initState() {
    // _future = getVideo();
    print(widget.url);
    _controller = VideoPlayerController.networkUrl(
        Uri.parse(widget.url),
        formatHint: VideoFormat.hls, videoPlayerOptions: VideoPlayerOptions())
      ..initialize().then((_) {
        setState(() {});
      });


    _controller.play();
    _controller.setLooping(true);
    super.initState();
  }

  getVideoPosition() {
    var duration = Duration(
        milliseconds: _controller.value.position.inMilliseconds.round());
    return [duration.inMinutes, duration.inSeconds]
        .map((seg) => seg.remainder(60).toString().padLeft(2, '0'))
        .join(':');
  }

  getVideoDuration() {
    var duration = Duration(
        milliseconds: _controller.value.duration.inMilliseconds.round());
    return [duration.inMinutes, duration.inSeconds]
        .map((seg) => seg.remainder(60).toString().padLeft(2, '0'))
        .join(':');
  }

  getVideoPercentage() {
    var position = Duration(
        milliseconds: _controller.value.position.inMilliseconds.round());
    var duration = Duration(
        milliseconds: _controller.value.duration.inMilliseconds.round());

    return ((position.inHours * 60 * 60 * 1000) +
            (position.inMinutes * 60 * 1000) +
            (position.inSeconds * 1000) +
            position.inMilliseconds) /
        ((duration.inHours * 60 * 60 * 1000) +
            (duration.inMinutes * 60 * 1000) +
            (duration.inSeconds * 1000) +
            duration.inMilliseconds);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: 240,
        width: MediaQuery.of(context).size.width,
        child: FutureBuilder(
          future: _future,
          builder: (ctx, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator.adaptive(),
              );
            } else if (snapshot.hasError) {
              return Text(snapshot.error!.toString());
            }
            return _controller.value.isInitialized
                ? AspectRatio(
                    aspectRatio: _controller.value.aspectRatio,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        VideoPlayer(_controller),
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          top: 0,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Duration currentPosition =
                                      _controller.value.position;
                                  Duration targetPosition = currentPosition -
                                      const Duration(seconds: 10);
                                  _controller.seekTo(targetPosition);
                                  _controller.play();
                                  setState(() {});
                                },
                                child: Container(
                                  width: 32,
                                  height: 32,
                                  padding: const EdgeInsets.all(4),
                                  decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.white38),
                                  child: SvgPicture.asset(
                                      "assets/svg/backward_10s.svg"),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _controller.value.isPlaying
                                        ? _controller.pause()
                                        : _controller.play();
                                  });
                                },
                                child: Container(
                                  width: 56,
                                  height: 56,
                                  padding: const EdgeInsets.all(16),
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 16),
                                  decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.white38),
                                  child:
                                      SvgPicture.asset("assets/svg/${_controller.value.isPlaying ? 'pause' : 'play'}.svg", color: Colors.white,),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  Duration currentPosition =
                                      _controller.value.position;
                                  Duration targetPosition = currentPosition +
                                      const Duration(seconds: 10);
                                  _controller.seekTo(targetPosition);
                                  _controller.play();
                                  setState(() {});
                                },
                                child: Container(
                                  width: 32,
                                  height: 32,
                                  padding: const EdgeInsets.all(4),
                                  decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.white38),
                                  child: SvgPicture.asset(
                                      "assets/svg/forward_10s.svg"),
                                ),
                              )
                            ],
                          ),
                        ),
                        ValueListenableBuilder(
                          valueListenable: _controller,
                          builder: (context, VideoPlayerValue value, child) {
                            //Do Something with the value.
                            return Positioned(
                                bottom: 12.3,
                                right: 17,
                                left: 17,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Wrap(
                                      crossAxisAlignment:
                                          WrapCrossAlignment.center,
                                      children: [
                                        Text(
                                          "الكیمیاء : فصل الثالث ",
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelLarge,
                                        ),
                                        Text(
                                          "(یحتوي علی ثلاثة دروس)",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall!
                                              .copyWith(color: Colors.white70),
                                        ),
                                      ],
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 8.0),
                                      child: LinearPercentIndicator(
                                          lineHeight: 12.0,
                                          percent: getVideoPercentage(),
                                          padding: EdgeInsets.zero,
                                          isRTL: (Get.locale!.languageCode ==
                                              "ar"),
                                          backgroundColor: Colors.white38,
                                          progressColor:
                                              Theme.of(context).cardColor,
                                          barRadius: const Radius.circular(20)),
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "${getVideoDuration()} / ${getVideoPosition()}",
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelLarge!
                                              .copyWith(
                                                  fontSize: 14,
                                                  fontWeight:
                                                      FontWeight.normal),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 3),
                                          decoration: BoxDecoration(
                                              color:
                                                  Theme.of(context).cardColor,
                                              borderRadius:
                                                  BorderRadius.circular(5)),
                                          child: Row(
                                            children: [
                                              GestureDetector(
                                                onTap: () {
                                                  if (_controller.value
                                                          .playbackSpeed ==
                                                      2) {
                                                    _controller
                                                        .setPlaybackSpeed(1.0);
                                                  } else {
                                                    _controller.setPlaybackSpeed(
                                                        _controller.value
                                                                .playbackSpeed +
                                                            0.25);
                                                  }
                                                  setState(() {});
                                                },
                                                child: Text(
                                                  "${_controller.value.playbackSpeed}x",
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodySmall,
                                                ),
                                              ),
                                              VerticalDivider(
                                                width: 10,
                                                thickness: 1,
                                                color: Colors.grey.shade300,
                                              ),
                                              GestureDetector(
                                                onTap: () {
                                                  Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                          builder: (builder) =>
                                                              const FullScreenVideoPlayer()));
                                                },
                                                child: SvgPicture.asset(
                                                    "assets/svg/screen_size.svg"),
                                              )
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  ],
                                ));
                          },
                        ),
                      ],
                    ),
                  )
                : const Center(child: CircularProgressIndicator.adaptive());
          },
        ));
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }
}

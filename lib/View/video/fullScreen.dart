import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:video_player/video_player.dart';
import 'package:wahaj/Models/CourseVideo.dart';
import 'package:wahaj/View/Video/widget/toolbar.dart';
import 'package:wahaj/View/widget/custom/image.dart';

class FullScreenVideoMode extends StatefulWidget {
  final CourseVideo video;
  const FullScreenVideoMode({
    super.key,
    required this.video,
  });

  @override
  State<FullScreenVideoMode> createState() => _FullScreenVideoModeState();
}

class _FullScreenVideoModeState extends State<FullScreenVideoMode> {
  late VideoPlayerController _controller;
  bool showControl = false;

  @override
  void initState() {
    _controller = VideoPlayerController.networkUrl(
      Uri.parse(widget.video.url),
    )..initialize().then((_) {
        setState(() {});
      });

    _controller.setLooping(true);
    _controller.play();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _controller.value.isInitialized
            ? GestureDetector(
                onTap: () {
                  setState(() {
                    showControl = !showControl;
                  });
                },
                child: AspectRatio(
                  aspectRatio: _controller.value.aspectRatio,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      !_controller.value.isPlaying
                          ? ImageWidget(
                              image: widget.video.thumbnailPath,
                              width: MediaQuery.of(context).size.width,
                              height: 280)
                          : VideoPlayer(_controller),
                      if (showControl)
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
                                  child: SvgPicture.asset(
                                    "assets/svg/${_controller.value.isPlaying ? 'pause' : 'play'}.svg",
                                    color: Colors.white,
                                  ),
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
                      VideoToolBar(
                        video: widget.video,
                        controller: _controller,
                        collapse: true,
                        update: () {
                          setState(() {});
                        },
                      )
                    ],
                  ),
                ),
              )
            : const Center(child: CircularProgressIndicator.adaptive()),
      ),
    );
  }

  @override
  void dispose() {
    // await ScreenProtector.protectDataLeakageOn();
    _controller.dispose();
    super.dispose();
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:video_player/video_player.dart';
import 'package:wahaj/Models/CourseVideo.dart';
import 'package:wahaj/View/Video/widget/toolbar.dart';
import 'package:wahaj/View/widget/custom/image.dart';

class FullScreenVideoMode extends StatefulWidget {
  final CourseVideo video;
  final VideoPlayerController controller;
  const FullScreenVideoMode({
    super.key,
    required this.video,
    required this.controller
  });

  @override
  State<FullScreenVideoMode> createState() => _FullScreenVideoModeState();
}

class _FullScreenVideoModeState extends State<FullScreenVideoMode> {
  // late VideoPlayerController _controller;
  bool showControl = false;
  //
  // @override
  // void initState() {
  //   _controller = VideoPlayerController.networkUrl(
  //     Uri.parse(widget.video.url),
  //   )..initialize().then((_) {
  //       setState(() {});
  //     });
  //
  //   _controller.setLooping(true);
  //   _controller.play();
  //   super.initState();
  // }


  @override
  Widget build(BuildContext context) {
    return Center(
      child: widget.controller.value.isInitialized
          ? GestureDetector(
        onTap: () {
          setState(() {
            showControl = !showControl;
          });
        },
        child: AspectRatio(
          aspectRatio: widget.controller.value.aspectRatio,
          child: Stack(
            fit: StackFit.expand,
            children: [
              VideoPlayer(widget.controller),
              if (showControl) ...[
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
                              widget.controller.value.position;
                          Duration targetPosition = currentPosition -
                              const Duration(seconds: 10);
                          widget.controller.seekTo(targetPosition);
                          widget.controller.play();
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
                            widget.controller.value.isPlaying
                                ? widget.controller.pause()
                                : widget.controller.play();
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
                            "assets/svg/${widget.controller.value.isPlaying ? 'pause' : 'play'}.svg",
                            color: Colors.white,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Duration currentPosition =
                              widget.controller.value.position;
                          Duration targetPosition = currentPosition +
                              const Duration(seconds: 10);
                          widget.controller.seekTo(targetPosition);
                          widget.controller.play();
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
                  controller: widget.controller,
                  collapse: true,
                  update: () {
                    setState(() {});
                  },
                )
              ]
            ],
          ),
        ),
      )
          : ImageWidget(
          image: widget.video.thumbnailPath,
          width: MediaQuery.of(context).size.width,
          height: 250),
    );
  }

}

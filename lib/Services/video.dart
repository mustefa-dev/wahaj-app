import 'package:video_player/video_player.dart';

String getVideoPosition(VideoPlayerController controller) {
  var duration = Duration(
      milliseconds: controller.value.position.inMilliseconds.round());
  return [duration.inMinutes, duration.inSeconds]
      .map((seg) => seg.remainder(60).toString().padLeft(2, '0'))
      .join(':');
}

String getVideoDuration(VideoPlayerController controller) {
  var duration = Duration(
      milliseconds: controller.value.duration.inMilliseconds.round());
  return [duration.inMinutes, duration.inSeconds]
      .map((seg) => seg.remainder(60).toString().padLeft(2, '0'))
      .join(':');
}

double getVideoPercentage(VideoPlayerController controller) {
  var position = Duration(
      milliseconds: controller.value.position.inMilliseconds.round());
  var duration = Duration(
      milliseconds: controller.value.duration.inMilliseconds.round());

  return ((position.inHours * 60 * 60 * 1000) +
      (position.inMinutes * 60 * 1000) +
      (position.inSeconds * 1000) +
      position.inMilliseconds) /
      ((duration.inHours * 60 * 60 * 1000) +
          (duration.inMinutes * 60 * 1000) +
          (duration.inSeconds * 1000) +
          duration.inMilliseconds);
}

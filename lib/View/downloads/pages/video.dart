import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';

class ViewDownloadedVideo extends StatefulWidget {
  final String url;
  final String title;
  final String thumbnail;
  const ViewDownloadedVideo({super.key, required this.url, required this.title, required this.thumbnail});

  @override
  State<ViewDownloadedVideo> createState() => _ViewDownloadedVideoState();
}

class _ViewDownloadedVideoState extends State<ViewDownloadedVideo> {
  late BetterPlayerController _controller;


  @override
  void initState() {
    BetterPlayerConfiguration betterPlayerConfiguration =
    const BetterPlayerConfiguration(
      aspectRatio: 16 / 9,
      fit: BoxFit.contain,
    );
    BetterPlayerDataSource dataSource = BetterPlayerDataSource(
      BetterPlayerDataSourceType.network,
      widget.url,
    );
    _controller = BetterPlayerController(betterPlayerConfiguration);
    _controller.setupDataSource(dataSource);
    setState(() {});
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black54,
        body: Center(
          child: AspectRatio(
          aspectRatio:  16 / 9,
          child: BetterPlayer(controller: _controller),
              ),
        ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

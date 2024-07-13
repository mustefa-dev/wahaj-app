import 'package:flutter/material.dart';
import 'package:jiffy/jiffy.dart';
import 'package:wahaj/Models/Replay.dart';
import 'package:wahaj/View/widget/custom/image.dart';

class ReplayRowWidget extends StatelessWidget {
  final Replay replay;
  const ReplayRowWidget({super.key, required this.replay});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ImageWidget(
                width: 27,
                height: 27,
                shape: BoxShape.circle,
                image: replay.userImage,
              ),
              const SizedBox(
                width: 8,
              ),
              Text.rich(
                textAlign: TextAlign.start,
                TextSpan(
                  children: [
                    TextSpan(
                      text: "${replay.userName} ",
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                    TextSpan(
                      text: " ${Jiffy.parse(replay.updateAt).fromNow()}",
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 8,
          ),
          Text(
            replay.text,
            style: Theme.of(context).textTheme.displaySmall,
          ),
        ],
      ),
    );
  }
}

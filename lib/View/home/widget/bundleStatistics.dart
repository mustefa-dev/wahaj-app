import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:jiffy/jiffy.dart';
import 'package:wahaj/Services/utils.dart';

class BundleStatistics extends StatelessWidget {
  final String favoriteCount;
  final String duration;
  final String lastUpdateDate;
  const BundleStatistics({super.key, required this.favoriteCount, required this.duration, required this.lastUpdateDate});

  String _formatDate(String date) {
    if (date.isEmpty) return '';
    try {
      return getLocalizeLastDate(Jiffy.parse(date).fromNow());
    } catch (e) {
      return date;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(favoriteCount,
                style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    fontSize: 12
                )),
            const SizedBox(
              width: 4,
            ),
            SvgPicture.asset(
              "assets/svg/heart.svg",
              width: 15,
              height: 15,
            ),
          ],
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(getLocalizeDuration(duration),
                style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    fontSize: 12
                )),
            const SizedBox(
              width: 4,
            ),
            SvgPicture.asset(
              "assets/svg/clock.svg",
              width: 15,
              height: 15,
            ),
          ],
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(_formatDate(lastUpdateDate),
                style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    fontSize: 12
                )),
            const SizedBox(
              width: 4,
            ),
            SvgPicture.asset(
              "assets/svg/calendar.svg",
              width: 15,
              height: 15,
            ),
          ],
        ),
      ],
    );
  }
}

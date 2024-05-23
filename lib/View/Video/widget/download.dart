import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:wahaj/Models/ItemHolder.dart';


class DownloadListItem extends StatelessWidget {
  const DownloadListItem({
    super.key,
    this.data,
    this.onTap,
    this.onActionTap,
    this.onCancel,
    required this.showFavorite
  });

  final ItemHolder? data;
  final void Function(TaskInfo?)? onTap;
  final void Function(TaskInfo)? onActionTap;
  final void Function(TaskInfo)? onCancel;
  final bool showFavorite;

  Widget? _buildTrailing(TaskInfo task) {
    if (task.status == DownloadTaskStatus.undefined) {
      return GestureDetector(
        onTap: () => onActionTap?.call(task),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(
              "assets/svg/arrow_down.svg",
              color: Colors.black,
              width: 18,
              height: 18,
            ),
            const SizedBox(
              width: 10,
            ),
            Text(
              "download".tr,
            )
          ],
        ),
      );
    } else if (task.status == DownloadTaskStatus.running) {
      return GestureDetector(
        onTap: () => onActionTap?.call(task),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(
              "assets/svg/pause.svg",
              width: 18,
              height: 18,
            ),
            const SizedBox(
              width: 10,
            ),
            Text(
              '${task.progress}%'.tr,
            )
          ],
        ),
      );
    } else if (task.status == DownloadTaskStatus.paused) {
      return GestureDetector(
        onTap: () => onActionTap?.call(task),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(
              "assets/svg/${(onCancel != null) ? 'play' : 'close'}.svg",
              width: 18,
              height: 18,
            ),
            const SizedBox(
              width: 10,
            ),
            Text(
              '${task.progress}%'.tr,
            )
          ],
        ),
      );
    } else if (task.status == DownloadTaskStatus.complete) {
      return GestureDetector(
        onTap: () => onActionTap?.call(task),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              "assets/svg/delete.svg",
              width: 18,
              height: 18,
            ),
            const SizedBox(
              width: 10,
            ),
            Text(
              "delete".tr,
            )
          ],
        ),
      );
    } else if (task.status == DownloadTaskStatus.canceled) {
      return GestureDetector(
        onTap: () => onActionTap?.call(task),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              "assets/svg/close.svg",
              width: 18,
              height: 18,
            ),
            const SizedBox(
              width: 10,
            ),
            Text(
              "cancel".tr,
            )
          ],
        ),
      );
    } else if (task.status == DownloadTaskStatus.failed) {
      return GestureDetector(
        onTap: () => onActionTap?.call(task),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              "assets/svg/refresh.svg",
              width: 18,
              height: 18,
            ),
            const SizedBox(
              width: 10,
            ),
            Text(
              "failed".tr,
            )
          ],
        ),
      );
    } else if (task.status == DownloadTaskStatus.enqueued) {
      return Text("pending".tr);
    } else {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if(showFavorite) GestureDetector(
          onTap: () async {
            // await favoriteController.makeVideoFavorite("id")
          },
          child: Container(
            padding: const EdgeInsets.symmetric(
                vertical: 5, horizontal: 10),
            decoration: BoxDecoration(
                color: Theme.of(context).disabledColor,
                borderRadius: BorderRadius.circular(16)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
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
                  "2K",
                  style: Theme.of(context)
                      .textTheme
                      .displaySmall!
                      .copyWith(fontSize: 14),
                )
              ],
            ),
          ),
        ),
        const SizedBox(
          width: 8,
        ),
        GestureDetector(
          onTap: data!.task!.status == DownloadTaskStatus.complete
              ? () {
            print(data!.task!.status);
            onTap!(data!.task);
          }
              : null,
          child: Container(
            padding: const EdgeInsets.symmetric(
                vertical: 5, horizontal: 10),
            decoration: BoxDecoration(
                color: Theme.of(context).disabledColor,
                borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.only(left: 8),
              child: _buildTrailing(data!.task!),
            ),
          ),
        ),
      ],
    );
  }
}
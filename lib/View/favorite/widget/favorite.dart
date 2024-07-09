import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/FavoriteController.dart';

class FavoriteVideoWidget extends StatefulWidget {
  final String id;
  final String favoriteCount;
  final Function(dynamic) update;
  final bool isFavorite;
  const FavoriteVideoWidget({Key? key, required this.favoriteCount, required this.id, required this.update, required this.isFavorite}) : super(key: key);

  @override
  State<FavoriteVideoWidget> createState() => _FavoriteVideoWidgetState();
}

class _FavoriteVideoWidgetState extends State<FavoriteVideoWidget> {
  final FavoriteController favoriteController = Get.find();
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        setState(() {
          loading = true;
        });

        await favoriteController
            .makeVideoFavorite(widget.id)
            .then((value) {
          widget.update(value);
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
              "assets/svg/${widget.isFavorite ? 'saved' : 'archive'}.svg",
              color: widget.isFavorite ? null : Theme.of(context).brightness == Brightness.light ? Colors.black : Colors.grey,
              width: 17,
              height: 17,
            ),
            const SizedBox(
              width: 4,
            ),
            Text(
              widget.favoriteCount,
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
    );
  }
}

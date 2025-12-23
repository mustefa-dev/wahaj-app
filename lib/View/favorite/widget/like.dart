import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/FavoriteController.dart';

class LikeVideoWidget extends StatefulWidget {
  final String id;
  final String likeCount;
  final bool isLiked;
  final Function(dynamic) update;
  const LikeVideoWidget({Key? key, required this.id, required this.update, required this.likeCount, required this.isLiked}) : super(key: key);

  @override
  State<LikeVideoWidget> createState() => _LikeVideoWidgetState();
}

class _LikeVideoWidgetState extends State<LikeVideoWidget> {
  final FavoriteController favoriteController = Get.find();
  bool loading = false;
  late bool _isLiked;

  @override
  void initState() {
    super.initState();
    _isLiked = widget.isLiked;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        setState(() {
          loading = true;
        });

        await favoriteController
            .likeVideo(widget.id)
            .then((value) {
              setState(() {
                _isLiked = value['isLiked'] ?? !_isLiked;
              });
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
              "assets/svg/heart2.svg",
              color: _isLiked ? Colors.red : (Theme.of(context).brightness == Brightness.light ? Colors.black : Colors.grey),
              width: 18,
              height: 18,
            ),
            const SizedBox(
              width: 4,
            ),
            Text(
              widget.likeCount,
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

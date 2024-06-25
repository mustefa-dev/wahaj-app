import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:wahaj/Utils/secrets.dart';

class ImageWidget extends StatelessWidget {
  final double width;
  final double height;
  final String image;
  final double? radius;
  final BoxShape? shape;
  final BoxFit? fit;
  final Alignment? alignment;
  const ImageWidget(
      {super.key,
        required this.image,
        required this.width,
        required this.height,
        this.radius,
        this.shape,
        this.alignment,
        this.fit
      });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        width: width,
        height: height,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(radius ?? 0),
          child: CachedNetworkImage(
            imageUrl: image.contains("http") ? image : "${Secrets.PROD_SERVER_BASE_URL}/$image",
            imageBuilder: (context, imageProvider) => Container(
              decoration: BoxDecoration(
                shape: shape ?? BoxShape.rectangle,
                image: DecorationImage(
                  image: imageProvider,
                  fit: fit ?? BoxFit.cover,
                  alignment: alignment ?? Alignment.center
                ),
              ),
            ),
            placeholder: (context, url) => _buildPlaceholder(context),
            errorWidget: (context, url, error) => _buildPlaceholder(context),
          ),
        )
    );
  }

  Widget _buildPlaceholder(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: shape != null ? null : BorderRadius.circular(radius ?? 0),
          shape: shape ?? BoxShape.rectangle,
        ),
        child: Lottie.asset('assets/animated/placeholder.json', fit: BoxFit.contain));
  }
}

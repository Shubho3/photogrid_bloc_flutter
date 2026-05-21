import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'shimmer_box.dart';

class CheckedImageView extends StatelessWidget {
  final String imageUrl;
  final BoxFit fit;
  final double? width;
  final double? height;
  final Widget? placeholder;
  final Widget? errorWidget;

  const CheckedImageView({
    super.key,
    required this.imageUrl,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.placeholder,
    this.errorWidget,
  });

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      fit: fit,
      width: width,
      height: height,
      placeholder: placeholder != null
          ? (_, _) => placeholder!
          : (_, _) => const ShimmerBox(borderRadius: 0),
      errorWidget: errorWidget != null
          ? (_, _, _) => errorWidget!
          : (_, _, _) => const ColoredBox(
                color: Color(0xFFEEEEEE),
                child: Center(
                  child: Icon(
                    Icons.error_outline,
                    color: Colors.redAccent,
                  ),
                ),
              ),
    );
  }
}

import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_template/core/styles/app_colors.dart';
import 'package:prithbrokenicons/prith_broken_icons.dart';

class CommonImageWidget extends StatelessWidget {
  final BoxFit? fit;
  final IconData? icon;
  final double? height;
  final double? width;
  final EdgeInsetsGeometry? padding;
  final String imageUrl;
  final double? iconSize;
  final bool isFromSplash;

  const CommonImageWidget({
    super.key,
    this.fit,
    this.icon,
    this.padding,
    this.height,
    this.width,
    this.iconSize,
    required this.imageUrl,
    this.isFromSplash = false,
  });

  @override
  Widget build(BuildContext context) {
    return imageUrl.isEmpty || imageUrl == 'null' || imageUrl.contains('null')
        ? Container(
            height: height,
            width: width,
            color: AppColors.colorWhite,
            child: icon == null
                ? Icon(
                    PrithBrokenIcons.gallery,
                    size: iconSize,
                    color: Colors.red.withValues(alpha: 0.5),
                  )
                : Icon(
                    icon ?? PrithBrokenIcons.gallery,
                    color: Colors.red.withValues(alpha: 0.5),
                    size: 30,
                  ),
          )
        : CachedNetworkImage(
            maxWidthDiskCache: 500,
            height: height,
            width: width,
            fit: fit ?? BoxFit.cover,
            imageUrl: imageUrl,
            placeholder: (context, loadingImage) {
              return Container(
                height: height,
                width: width,
                color: AppColors.colorWhite,
                child: isFromSplash
                    ? SizedBox.shrink()
                    : icon == null
                    ? Icon(
                        PrithBrokenIcons.gallery,
                        size: iconSize,
                        color: Colors.red.withValues(alpha: 0.5),
                      )
                    : Icon(
                        icon ?? PrithBrokenIcons.gallery,
                        color: Colors.red.withValues(alpha: 0.5),
                        size: 30,
                      ),
              );
            },
            errorWidget: (context, url, error) {
              return Container(
                height: height,
                width: width,
                color: AppColors.colorWhite,
                child: isFromSplash
                    ? SizedBox.shrink()
                    : icon == null
                    ? Icon(
                        PrithBrokenIcons.gallery,
                        size: iconSize,
                        color: Colors.red.withValues(alpha: 0.5),
                      )
                    : Icon(
                        icon ?? PrithBrokenIcons.gallery,
                        color: Colors.red.withValues(alpha: 0.5),
                        size: 30,
                      ),
              );
            },
          );
  }
}

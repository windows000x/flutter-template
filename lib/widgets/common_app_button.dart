import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prithbrokenicons/prith_broken_icons.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:flutter_template/core/styles/app_colors.dart';
import 'package:flutter_template/core/styles/app_text_style.dart';

class CommonAppButton extends StatelessWidget {
  final String text;
  final Function() onTap;
  final bool isOutline;
  final double? height;
  final double? width;
  final double radius;
  final EdgeInsetsGeometry? padding;
  final Color? colorPrimary;
  final bool loading;
  final Color? borderColor;
  final Color? textColor;
  final Color? iconColor;
  final Color loaderColor;
  final TextStyle? textStyle;
  final String? iconAsset;
  final IconData? iconData;

  const CommonAppButton({
    super.key,
    required this.text,
    required this.onTap,
    this.isOutline = false,
    this.height,
    this.width,
    this.radius = 8,
    this.padding,
    this.colorPrimary,
    this.textColor,
    this.textStyle,
    this.iconAsset,
    this.iconData,
    this.iconColor,
    this.borderColor,
    this.loading = false,
    this.loaderColor = AppColors.colorWhite,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: loading
          ? null
          : () {
              FocusManager.instance.primaryFocus?.unfocus();
              onTap.call();
            },
      child: Container(
        width: width,
        height: height ?? 60.h,
        padding: padding ?? const EdgeInsets.all(14).r,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          color: isOutline || loading
              ? Colors.grey
              : colorPrimary ?? AppColors.colorPrimary,
          border: isOutline
              ? Border.all(
                  width: 1,
                  color: loading
                      ? AppColors.colorPrimary
                      : borderColor ?? AppColors.colorPrimary,
                )
              : null,
        ),
        child: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (iconAsset != null) ...[
                Image.asset(
                  iconAsset ?? "",
                  color: iconColor,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      PrithBrokenIcons.image,
                      color: AppColors.colorWhite,
                    );
                  },
                ),
                10.horizontalSpace,
              ],
              if (iconData != null) ...[
                Icon(
                  iconData ?? PrithBrokenIcons.image,
                  color: AppColors.colorWhite,
                ),
                10.horizontalSpace,
              ],
              if (!loading)
                Text(
                  text,
                  style:
                      textStyle ??
                      AppTextStyles.textStylePoppinsBold.copyWith(
                        color:
                            textColor ??
                            (isOutline
                                ? AppColors.colorPrimary
                                : loading
                                ? AppColors.colorBlack
                                : AppColors.colorWhite),
                        fontSize: 13.sp,
                      ),
                ),
              if (loading)
                LoadingAnimationWidget.progressiveDots(
                  color: isOutline ? AppColors.colorPrimary : loaderColor,
                  size: 50.sp,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

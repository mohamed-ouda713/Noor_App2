import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:noor_app/core/constants/app_assets.dart';
import 'package:noor_app/theme/app_colors.dart';
import 'package:noor_app/theme/app_text_styles.dart';

class TasbeehInnerCircle extends StatelessWidget {
  final double size;
  final String dhikr;
  final String hintText;
  final Widget? icon;

  const TasbeehInnerCircle({
    super.key,
    required this.size,
    required this.dhikr,
    required this.hintText,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.tasbeehSurface,
        boxShadow: [
          BoxShadow(
            color: AppColors.tasbeehCircleShadow.withValues(alpha: 0.08),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon ??
              SvgPicture.asset(
                AppAssets.noorAppLogoSvg,
                width: 40,
                height: 38,
                colorFilter: const ColorFilter.mode(
                  AppColors.tasbeehSunIcon,
                  BlendMode.srcIn,
                ),
              ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              dhikr,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: AppTextStyles.headlineLarge,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            hintText,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.tasbeehHintText,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

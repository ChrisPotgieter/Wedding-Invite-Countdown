import 'package:flutter/material.dart';
import 'package:weddingsite2/core/constants/app_assets.dart';
import 'package:weddingsite2/core/constants/wedding_info.dart';
import 'package:weddingsite2/core/theme/theme.dart';

class MobileUs extends StatelessWidget {
  const MobileUs({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;

    return Container(
      width: width,
      color: AppColors.charcoal,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              children: [
                Text(
                  WeddingInfo.storyHeadlineMobile,
                  style: AppTextStyles.heading(
                    color: AppColors.softGold,
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  WeddingInfo.storyBodyMobile,
                  style: AppTextStyles.body(
                    color: AppColors.lightGray,
                    fontSize: 18,
                    fontWeight: FontWeight.w200,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          SizedBox(
            height: height * 0.6,
            width: double.infinity,
            child: Image.asset(
              AppAssets.storyPhotoMobile,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 15),
        ],
      ),
    );
  }
}

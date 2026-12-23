import 'package:flutter/material.dart';
import 'package:weddingsite2/core/constants/app_assets.dart';
import 'package:weddingsite2/core/constants/wedding_info.dart';
import 'package:weddingsite2/core/theme/theme.dart';
import 'package:weddingsite2/core/utils/screen_utils.dart';
import 'package:weddingsite2/shared/widgets/floating_firefly.dart';

class StorySection extends StatelessWidget {
  const StorySection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MyUtility(context).height;
    final screenWidth = MyUtility(context).width;

    return Container(
      height: screenHeight,
      width: screenWidth,
      color: AppColors.charcoal,
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Image.asset(
              AppAssets.storyPhoto,
              fit: BoxFit.cover,
              filterQuality: FilterQuality.high,
            ),
          ),
          Expanded(
            flex: 2,
            child: Stack(
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          WeddingInfo.storyHeadline,
                          style: AppTextStyles.heading(
                            color: AppColors.softGold,
                            fontSize: screenWidth / 40,
                            fontWeight: FontWeight.w200,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xxl),
                        Text(
                          WeddingInfo.storyBody,
                          style: AppTextStyles.body(
                            color: AppColors.lightGray,
                            fontSize: screenWidth / 75,
                            fontWeight: FontWeight.w200,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                ...List.generate(4, (_) => const FloatingFirefly()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

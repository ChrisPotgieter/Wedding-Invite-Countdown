import 'package:flutter/material.dart';
import 'package:weddingsite2/core/constants/app_assets.dart';
import 'package:weddingsite2/core/constants/wedding_info.dart';
import 'package:weddingsite2/core/theme/theme.dart';
import 'package:weddingsite2/core/utils/screen_utils.dart';

class MobileVenueSection extends StatelessWidget {
  const MobileVenueSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;

    return Container(
      width: MyUtility(context).width,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppAssets.venueBackground),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 20),
          Container(
            width: MyUtility(context).width * 0.80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: AppColors.cream.withValues(alpha: 0.8),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  WeddingInfo.venueTitleMobile,
                  style: AppTextStyles.heading(
                    color: AppColors.darkText,
                    fontSize: screenWidth / 14,
                    fontWeight: FontWeight.w600,
                    height: 1.4,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 15),
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.xs),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ...WeddingInfo.venueRulesMobile.map(
                        (rule) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Text(
                            rule,
                            style: AppTextStyles.body(
                              color: AppColors.darkText,
                              fontSize: screenWidth / 25,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:weddingsite2/core/constants/app_assets.dart';
import 'package:weddingsite2/core/constants/wedding_info.dart';
import 'package:weddingsite2/core/theme/theme.dart';
import 'package:weddingsite2/core/utils/screen_utils.dart';

class VenueSection extends StatelessWidget {
  const VenueSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MyUtility(context).width;

    return Container(
      height: MyUtility(context).height,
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
          Container(
            height: MyUtility(context).height * 0.80,
            width: MyUtility(context).width * 0.80,
            color: AppColors.cream.withValues(alpha: 0.8),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  WeddingInfo.venueTitle,
                  style: AppTextStyles.heading(
                    color: AppColors.darkText,
                    fontSize: screenWidth / 35,
                    fontWeight: FontWeight.w600,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ...WeddingInfo.venueRules.map(
                      (rule) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Text(
                          rule,
                          style: AppTextStyles.body(
                            color: AppColors.darkText,
                            fontSize: screenWidth / 70,
                          ),
                          textAlign: TextAlign.start,
                        ),
                      ),
                    ),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '• Kindly note: ',
                            style: AppTextStyles.body(
                              color: AppColors.darkText,
                              fontSize: screenWidth / 70,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text: 'No children will be attending our wedding.',
                            style: AppTextStyles.body(
                              color: AppColors.darkText,
                              fontSize: screenWidth / 70,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

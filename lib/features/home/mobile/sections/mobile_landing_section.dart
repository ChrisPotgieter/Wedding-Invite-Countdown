import 'dart:async';

import 'package:flutter/material.dart';
import 'package:weddingsite2/core/constants/app_assets.dart';
import 'package:weddingsite2/core/constants/wedding_info.dart';
import 'package:weddingsite2/core/theme/theme.dart';
import 'package:weddingsite2/core/utils/screen_utils.dart';
import 'package:weddingsite2/core/utils/wedding_countdown.dart';
import 'package:weddingsite2/shared/widgets/floating_firefly.dart';
import 'package:weddingsite2/shared/widgets/hamburger_icon.dart';

class MobileLanding extends StatefulWidget {
  const MobileLanding({super.key});

  @override
  State<MobileLanding> createState() => _MobileLandingState();
}

class _MobileLandingState extends State<MobileLanding> {
  late Timer _timer;
  String _countdownText = '';

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    _updateCountdown();
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => _updateCountdown(),
    );
  }

  void _updateCountdown() {
    setState(() {
      _countdownText = WeddingCountdown.format(WeddingInfo.weddingDate);
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MyUtility(context).height / 1.3,
      width: MyUtility(context).width,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppAssets.hero),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.xs),
                  child: Row(
                    children: [
                      Text(
                        WeddingInfo.monogram,
                        style: AppTextStyles.monogram(),
                      ),
                      const Spacer(),
                      HamburgerIcon(
                        IconColors: AppColors.white,
                        pageTitle: '',
                        pageIndex: 0,
                        type: 'Accomadation',
                      ),
                    ],
                  ),
                ),
                SizedBox(height: MyUtility(context).height / 8),
                Text(
                  WeddingInfo.dateLabel,
                  style: AppTextStyles.display(
                    color: AppColors.gold,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    height: 0.6,
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  WeddingInfo.coupleNames,
                  style: AppTextStyles.display(
                    fontSize: MyUtility(context).width / 8,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Text(
                  _countdownText,
                  style: AppTextStyles.countdown(fontSize: 30),
                ),
                Text(
                  'MONTHS : WEEKS : DAYS : HOURS : MIN : SEC',
                  style: AppTextStyles.caption(fontSize: 12),
                ),
              ],
            ),
          ),
          ...List.generate(2, (_) => const FloatingFirefly()),
        ],
      ),
    );
  }
}

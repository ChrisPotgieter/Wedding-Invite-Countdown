import 'dart:async';

import 'package:flutter/material.dart';
import 'package:weddingsite2/core/constants/app_assets.dart';
import 'package:weddingsite2/core/constants/wedding_info.dart';
import 'package:weddingsite2/core/theme/theme.dart';
import 'package:weddingsite2/core/utils/screen_utils.dart';
import 'package:weddingsite2/core/utils/wedding_countdown.dart';
import 'package:weddingsite2/shared/widgets/floating_firefly.dart';
import 'package:weddingsite2/shared/widgets/site_app_bar.dart';

class HeroSection extends StatefulWidget {
  const HeroSection({super.key});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection> {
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
      height: MyUtility(context).height,
      width: MyUtility(context).width,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppAssets.hero),
          fit: BoxFit.fill,
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Column(
              children: [
                MyAppBar(type: 'HOME'),
                const Spacer(),
                Center(
                  child: SizedBox(
                    width: 750,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          WeddingInfo.dateLabel,
                          style: AppTextStyles.display(
                            color: AppColors.gold,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            height: 0.6,
                          ),
                        ),
                        Text(
                          WeddingInfo.coupleNames,
                          style: AppTextStyles.display(fontSize: 70),
                        ),
                        Align(
                          alignment: Alignment.center,
                          child: Text(
                            _countdownText,
                            style: AppTextStyles.countdown(fontSize: 48),
                          ),
                        ),
                        Align(
                          alignment: Alignment.center,
                          child: Text(
                            'MONTHS : WEEKS : DAYS : HOURS : MINUTES : SECONDS',
                            style: AppTextStyles.caption(fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
          ...List.generate(2, (_) => const FloatingFirefly()),
        ],
      ),
    );
  }
}

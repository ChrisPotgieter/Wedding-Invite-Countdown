import 'package:flutter/material.dart';
import 'package:weddingsite2/core/constants/app_assets.dart';
import 'package:weddingsite2/core/constants/wedding_info.dart';
import 'package:weddingsite2/core/theme/theme.dart';
import 'package:weddingsite2/core/utils/screen_utils.dart';
import 'package:weddingsite2/shared/widgets/bank_dialog.dart';
import 'package:weddingsite2/shared/widgets/buttons/ghost_button.dart';
import 'package:weddingsite2/shared/widgets/floating_firefly.dart';

class GeldSection extends StatefulWidget {
  const GeldSection({super.key});

  @override
  State<GeldSection> createState() => _GeldSectionState();
}

class _GeldSectionState extends State<GeldSection> {
  Future<void> _popup() => showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            backgroundColor: AppColors.dialogScrim,
            child: BankDialog(closeDialog: () => Navigator.pop(context)),
          );
        },
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MyUtility(context).height * 0.50,
      width: MyUtility(context).width,
      decoration: BoxDecoration(
        image: DecorationImage(
          colorFilter: ColorFilter.mode(
            Colors.black.withValues(alpha: 0.5),
            BlendMode.darken,
          ),
          image: const AssetImage(AppAssets.footer),
          fit: BoxFit.fill,
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  WeddingInfo.giftQuote,
                  style: AppTextStyles.heading(fontSize: 30),
                  textAlign: TextAlign.center,
                ),
                Text(
                  WeddingInfo.giftBody,
                  style: AppTextStyles.body(
                    letterSpacing: 2,
                    height: 1.7,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.xl),
                GhostButtons(onTap: _popup, text: 'Send Money'),
                const SizedBox(height: AppSpacing.xl),
              ],
            ),
          ),
          ...List.generate(4, (_) => const FloatingFirefly()),
        ],
      ),
    );
  }
}

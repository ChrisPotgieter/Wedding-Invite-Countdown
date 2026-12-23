import 'package:flutter/material.dart';
import 'package:weddingsite2/core/constants/wedding_info.dart';
import 'package:weddingsite2/core/theme/theme.dart';
import 'package:weddingsite2/core/utils/screen_utils.dart';
import 'package:weddingsite2/features/accommodation/accommodation_page.dart';
import 'package:weddingsite2/features/home/desktop/desktop_home_page.dart';
import 'package:weddingsite2/shared/widgets/buttons/ghost_button.dart';

class MyAppBar extends StatelessWidget {
  final String type;

  const MyAppBar({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: AppSpacing.xl,
        left: MyUtility(context).width * AppSpacing.sectionPaddingFactor,
        right: MyUtility(context).width * AppSpacing.sectionPaddingFactor,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(WeddingInfo.monogram, style: AppTextStyles.monogram()),
          Row(
            children: [
              Visibility(
                visible: type != 'HOME',
                child: GhostButtons(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const Material(child: MainPage()),
                      ),
                    );
                  },
                  text: 'Home',
                ),
              ),
              const SizedBox(width: 25),
              Visibility(
                visible: type != 'ACCOMMODATION',
                child: GhostButtons(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const Material(child: Accomadation()),
                      ),
                    );
                  },
                  text: 'Accommodation',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

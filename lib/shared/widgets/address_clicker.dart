import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:weddingsite2/core/theme/theme.dart';
import 'package:weddingsite2/core/utils/screen_utils.dart';
import 'package:weddingsite2/shared/widgets/star_rating.dart';

class AddressClicker extends StatefulWidget {
  final double width;
  final double height;
  final String title;
  final String description;
  final String imagePath;
  final String url;
  final String km;
  final double raiting;

  const AddressClicker({
    super.key,
    required this.description,
    required this.height,
    required this.title,
    required this.width,
    required this.imagePath,
    required this.url,
    required this.km,
    required this.raiting,
  });

  @override
  State<AddressClicker> createState() => _AddressClickerState();
}

class _AddressClickerState extends State<AddressClicker> {
  Future<void> _launchUrl() async {
    final url = Uri.parse(widget.url);
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    final mobile = MyUtility(context).width < AppSpacing.mobileBreakpoint;

    return Padding(
      padding: EdgeInsets.all(mobile ? 2 : 8),
      child: InkWell(
        onTap: _launchUrl,
        child: Container(
          width: mobile
              ? MyUtility(context).width
              : MyUtility(context).width / 4,
          height: MyUtility(context).height / 5,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            color: AppColors.white.withValues(alpha: 0.7),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: widget.height,
                width: widget.width,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(widget.imagePath),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    widget.title,
                    style: GoogleFonts.playfairDisplay(
                      color: AppColors.darkText,
                      fontSize: mobile ? 18 : MyUtility(context).width / 82,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  SizedBox(
                    width: mobile
                        ? MyUtility(context).width / 1.5
                        : MyUtility(context).width / 5,
                    child: Column(
                      children: [
                        Text(
                          widget.km,
                          style: GoogleFonts.playfairDisplay(
                            color: AppColors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            fontStyle: FontStyle.italic,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        SizedBox(
                          width: mobile
                              ? MyUtility(context).width / 1.9
                              : MyUtility(context).width / 7.5,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: AppColors.darkText,
                            ),
                            padding: const EdgeInsets.all(5),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  widget.raiting.toString(),
                                  style: GoogleFonts.playfairDisplay(
                                    color: AppColors.white,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.xs),
                                ShinyFireflyStarsDisplay(
                                  rating: widget.raiting,
                                  totalStars: 5,
                                  size: 15,
                                ),
                              ],
                            ),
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
      ),
    );
  }
}

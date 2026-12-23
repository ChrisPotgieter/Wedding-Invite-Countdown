import 'package:weddingsite2/core/theme/theme.dart';
import 'package:weddingsite2/core/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class IconTextDetail extends StatefulWidget {
  double width;
  double height;
  String title;
  String description;
  String imagePath;
  Function? view;
  IconTextDetail({
    super.key,
    required this.description,
    required this.height,
    required this.title,
    required this.width,
    required this.imagePath,
    this.view,
  });

  @override
  State<IconTextDetail> createState() => _IconTextDetailState();
}

class _IconTextDetailState extends State<IconTextDetail> {
  @override
  Widget build(BuildContext context) {
    bool mobile = MyUtility(context).width < 600;
    return Padding(
      padding: mobile ? EdgeInsets.all(2) : EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment:
            mobile ? MainAxisAlignment.center : MainAxisAlignment.start,
        crossAxisAlignment:
            mobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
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
          SizedBox(width: 15),
          Column(
            crossAxisAlignment:
                mobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
            mainAxisAlignment:
                mobile ? MainAxisAlignment.center : MainAxisAlignment.start,
            children: [
              Text(
                widget.title,
                style: GoogleFonts.playfairDisplay(
                  color: AppColors.gold,
                  fontSize: mobile ? 18 : MyUtility(context).width / 75,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Visibility(
                visible: widget.view == null,
                child: Text(
                  widget.description,
                  style: GoogleFonts.playfairDisplay(
                    color: Colors.white,
                    fontSize: mobile ? 15 : MyUtility(context).width / 105,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              Visibility(
                visible: widget.view != null,
                child: Row(
                  children: [
                    Text(
                      "Click",
                      style: GoogleFonts.playfairDisplay(
                        color: Colors.white,
                        fontSize: mobile ? 15 : MyUtility(context).width / 105,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        widget.view!();
                      },
                      child: Text(
                        " here ",
                        style: GoogleFonts.playfairDisplay(
                          color: Colors.blueAccent, // Typical link color
                          decoration:
                              TextDecoration
                                  .underline, // Underline to look like a link
                          fontSize:
                              mobile ? 15 : MyUtility(context).width / 105,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Text(
                      "for directions",
                      style: GoogleFonts.playfairDisplay(
                        color: Colors.white,
                        fontSize: mobile ? 15 : MyUtility(context).width / 105,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

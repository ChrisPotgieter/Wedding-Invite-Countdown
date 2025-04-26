import 'package:weddingsite2/CommonUi/starRating.dart';
import 'package:weddingsite2/myutility.dart';
import 'package:flutter/material.dart';

import 'package:weddingsite2/CommonUi/Colors/myColors.dart';
import 'package:weddingsite2/myutility.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class AddressClicker extends StatefulWidget {
  double width;
  double height;
  String title;
  String description;
  String imagePath;
  String url;
  String km;
  double raiting;
  AddressClicker({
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
  @override
  Widget build(BuildContext context) {
    final Uri _url = Uri.parse(widget.url);
    Future<void> _launchUrl() async {
      if (!await launchUrl(_url)) {
        throw Exception('Could not launch $_url');
      }
    }

    bool mobile = MyUtility(context).width < 600;
    return Padding(
      padding: mobile ? EdgeInsets.all(2) : EdgeInsets.all(8.0),
      child: InkWell(
        onTap: () {
          _launchUrl();
        },
        child: Container(
          width:
              mobile ? MyUtility(context).width : MyUtility(context).width / 4,
          height:
              mobile
                  ? MyUtility(context).height / 5
                  : MyUtility(context).height / 5,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(25)),
            color: const Color.fromARGB(255, 255, 255, 255).withOpacity(0.7),
          ),
          child: Row(
            mainAxisAlignment:
                mobile ? MainAxisAlignment.center : MainAxisAlignment.center,
            crossAxisAlignment:
                mobile ? CrossAxisAlignment.center : CrossAxisAlignment.center,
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
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    widget.title,
                    style: GoogleFonts.playfairDisplay(
                      color: const Color.fromARGB(255, 43, 43, 43),
                      fontSize: mobile ? 18 : MyUtility(context).width / 82,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  SizedBox(
                    width:
                        mobile
                            ? MyUtility(context).width / 1.5
                            : MyUtility(context).width / 5,
                    child: Column(
                      children: [
                        Text(
                          widget.km,
                          style: GoogleFonts.playfairDisplay(
                            color: const Color.fromARGB(255, 0, 0, 0),
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            fontStyle: FontStyle.italic,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 8),
                        SizedBox(
                          width:
                              mobile
                                  ? MyUtility(context).width / 1.9
                                  : MyUtility(context).width / 7.5,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(
                                Radius.circular(10),
                              ),
                              color: const Color.fromARGB(255, 43, 43, 43),
                            ),

                            padding: EdgeInsets.all(5),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  widget.raiting.toString(),
                                  style: GoogleFonts.playfairDisplay(
                                    color: const Color.fromARGB(
                                      255,
                                      255,
                                      255,
                                      255,
                                    ),
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(width: 8),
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

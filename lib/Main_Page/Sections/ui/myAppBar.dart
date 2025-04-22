import 'package:weddingsite2/CommonUi/buttons/ghostButtons.dart';
import 'package:weddingsite2/CommonUi/buttons/glowHoverButton.dart';
import 'package:weddingsite2/Main_Page/Sections/accomadation.dart';
import 'package:weddingsite2/Main_Page/mainPage.dart';
import 'package:weddingsite2/myutility.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyAppBar extends StatefulWidget {
  String type;
  MyAppBar({super.key, required this.type});

  @override
  State<MyAppBar> createState() => _MyAppBarState();
}

class _MyAppBarState extends State<MyAppBar> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Padding(
        padding: EdgeInsets.only(
          top: 30,
          left: MyUtility(context).width * 0.05,
          right: MyUtility(context).width * 0.05,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'CY',
              style: GoogleFonts.licorice(color: Colors.white, fontSize: 50),
            ),
            SizedBox(
              child: Row(
                children: [
                  Visibility(
                    visible: widget.type != "HOME",
                    child: GhostButtons(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Material(child: MainPage()),
                          ),
                        );
                      },
                      text: 'Home',
                    ),
                  ),
                  const SizedBox(width: 25),
                  Visibility(
                    visible: widget.type != "ACCOMMODATION",
                    child: GhostButtons(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => Material(child: Accomadation()),
                          ),
                        );
                      },
                      text: 'Accommodation',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

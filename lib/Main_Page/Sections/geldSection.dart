import 'package:weddingsite2/CommonUi/Colors/myColors.dart';
import 'package:weddingsite2/CommonUi/bankDialog.dart';
import 'package:weddingsite2/CommonUi/buttons/ghostButtons.dart';
import 'package:weddingsite2/CommonUi/floatingFirefly.dart';
import 'package:weddingsite2/myutility.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GeldSection extends StatefulWidget {
  const GeldSection({super.key});

  @override
  State<GeldSection> createState() => _GeldSectionState();
}

class _GeldSectionState extends State<GeldSection> {
  Future popup() => showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.white.withOpacity(0.5),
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
            Colors.black.withOpacity(0.5),
            BlendMode.darken,
          ),
          image: AssetImage('images/footerImage.png'),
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
                  '"Cash to stash beats a shelf full of trash."',
                  style: GoogleFonts.playfairDisplay(
                    color: Mycolors().gold,
                    fontSize: 30,
                  ),
                  textAlign: TextAlign.center,
                ),
                Text(
                  "Your presence at our wedding means the world to us.\nIf you wish to bless us with a gift, a contribution will be\ndeeply appreciated.",
                  style: GoogleFonts.lora(
                    color: Colors.white,
                    fontSize: 16,
                    letterSpacing: 2,
                    fontWeight: FontWeight.w400,
                    height: 1.7,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 30),
                GhostButtons(
                  onTap: () {
                    popup();
                  },
                  text: 'Send Money',
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
          ...List.generate(4, (index) => const FloatingFirefly()),
        ],
      ),
    );
  }
}

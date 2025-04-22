import 'package:weddingsite2/CommonUi/Colors/myColors.dart';
import 'package:weddingsite2/CommonUi/buttons/ghostButtons.dart';
import 'package:weddingsite2/CommonUi/floatingFirefly.dart';
import 'package:weddingsite2/myutility.dart' show MyUtility;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MobileUs extends StatefulWidget {
  const MobileUs({super.key});

  @override
  State<MobileUs> createState() => _MobileUsState();
}

class _MobileUsState extends State<MobileUs> {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Container(
      width: width,
      color: const Color.fromARGB(255, 46, 46, 46),
      child: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text(
                        "Join us as we begin the beautiful\njourney of a lifetime one filled\nwith love, laughter, and the\npromise of forever",
                        style: GoogleFonts.playfairDisplay(
                          color: const Color.fromARGB(255, 194, 168, 120),
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "Our love story may not be the focus—what truly matters is the love we share. It is genuine, warm, and loyal, rooted in our faith in God. As we stand together, we’re not just joining our lives, but becoming one in the eyes and hands of God. It is His blessing and guidance that lead us into this marriage, and His presence that will sustain us on the journey ahead.",
                        style: GoogleFonts.lora(
                          color: const Color.fromARGB(255, 219, 219, 219),
                          fontSize: 18,
                          fontWeight: FontWeight.w200,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: height * 0.6,
                  width: double.infinity,
                  child: Image.asset('images/photo.jpg', fit: BoxFit.contain),
                ),
                SizedBox(height: 15),
              ],
            ),
          ),
          // ...List.generate(2, (index) => const FloatingFirefly()),
        ],
      ),
    );
  }
}

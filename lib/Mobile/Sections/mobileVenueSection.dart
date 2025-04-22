import 'package:weddingsite2/CommonUi/Colors/myColors.dart';
import 'package:weddingsite2/myutility.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MobileVenueSection extends StatefulWidget {
  const MobileVenueSection({super.key});

  @override
  State<MobileVenueSection> createState() => _MobileVenueSectionState();
}

class _MobileVenueSectionState extends State<MobileVenueSection> {
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return Container(
      //height: MyUtility(context).height,
      width: MyUtility(context).width,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('images/ezImage.png'),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 20),
          Container(
            //height: MyUtility(context).height / 1.2,
            width: MyUtility(context).width * 0.80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(10)),
              color: const Color.fromARGB(255, 245, 245, 220).withOpacity(0.8),
            ),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Esperanza Venue Rules",
                  style: GoogleFonts.playfairDisplay(
                    color: const Color.fromARGB(255, 43, 43, 43),
                    fontSize: screenWidth / 14,
                    fontWeight: FontWeight.w600,
                    height: 1.4,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 15),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "• No alcohol may be brought onto the premises, including the parking area.\n (On the spot fine of R2000). Cash bar available.",
                        style: GoogleFonts.lora(
                          color: const Color.fromARGB(255, 43, 43, 43),
                          fontSize: screenWidth / 25,
                          height: 1.6,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "• Please adhere to the speed limit, as there are many animals roaming the\n premises.",
                        style: GoogleFonts.lora(
                          color: const Color.fromARGB(255, 43, 43, 43),
                          fontSize: screenWidth / 25,
                          height: 1.6,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "• No drugs or marijuana are allowed on the premises.",
                        style: GoogleFonts.lora(
                          color: const Color.fromARGB(255, 43, 43, 43),
                          fontSize: screenWidth / 25,
                          height: 1.6,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "• Do not damage trees, break branches, bend or cut branches, or pull out\n plants. Respect nature!",
                        style: GoogleFonts.lora(
                          color: const Color.fromARGB(255, 43, 43, 43),
                          fontSize: screenWidth / 25,
                          height: 1.6,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "• No children will be attending our wedding.",
                        style: GoogleFonts.lora(
                          color: const Color.fromARGB(255, 43, 43, 43),
                          fontSize: screenWidth / 25,
                          height: 1.6,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}

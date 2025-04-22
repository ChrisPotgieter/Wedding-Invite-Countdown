import 'package:weddingsite2/CommonUi/Colors/myColors.dart';
import 'package:weddingsite2/myutility.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class VenueSection extends StatefulWidget {
  const VenueSection({super.key});

  @override
  State<VenueSection> createState() => _VenueSectionState();
}

class _VenueSectionState extends State<VenueSection> {
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return Container(
      height: MyUtility(context).height,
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
          Container(
            height: MyUtility(context).height * 0.80,
            width: MyUtility(context).width * 0.80,
            color: const Color.fromARGB(255, 245, 245, 220).withOpacity(0.8),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Esperanza Venue & Wedding Rules",
                  style: GoogleFonts.playfairDisplay(
                    color: const Color.fromARGB(255, 43, 43, 43),
                    fontSize: screenWidth / 35,
                    fontWeight: FontWeight.w600,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 30),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "• No alcohol may be brought onto the premises, including the parking area.\n   (On the spot fine of R2000). Cash bar available.",
                      style: GoogleFonts.lora(
                        color: const Color.fromARGB(255, 43, 43, 43),
                        fontSize: screenWidth / 70,
                        height: 1.6,
                      ),
                      textAlign: TextAlign.start,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "• Please adhere to the speed limit, as there are many animals roaming the\n   premises.",
                      style: GoogleFonts.lora(
                        color: const Color.fromARGB(255, 43, 43, 43),
                        fontSize: screenWidth / 70,
                        height: 1.6,
                      ),
                      textAlign: TextAlign.start,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "• No drugs or marijuana are allowed on the premises.",
                      style: GoogleFonts.lora(
                        color: const Color.fromARGB(255, 43, 43, 43),
                        fontSize: screenWidth / 70,
                        height: 1.6,
                      ),
                      textAlign: TextAlign.start,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "• Do not damage trees, break branches, bend or cut branches, or pull out\n   plants. Respect nature!",
                      style: GoogleFonts.lora(
                        color: const Color.fromARGB(255, 43, 43, 43),
                        fontSize: screenWidth / 70,
                        height: 1.6,
                      ),
                      textAlign: TextAlign.start,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "• No children will be attending our wedding.",
                      style: GoogleFonts.lora(
                        color: const Color.fromARGB(255, 43, 43, 43),
                        fontSize: screenWidth / 70,
                        height: 1.6,
                      ),
                      textAlign: TextAlign.start,
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );

    /* Container(
      height: MyUtility(context).height,
      width: MyUtility(context).width,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: EdgeInsets.only(left: MyUtility(context).width * 0.08),
            child: SizedBox(
              width: MyUtility(context).width * 0.40,
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'Esperanza\nEquestrian centre & Venue\n\n',
                      style: GoogleFonts.playfairDisplay(
                        color: Colors.white,
                        fontSize: 30,
                      ),
                    ),
                    TextSpan(
                      text:
                          "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.",
                      style: GoogleFonts.lora(
                          color: Colors.white,
                          fontSize: 16,
                          letterSpacing: 2,
                          fontWeight: FontWeight.w400,
                          height: 1.7),
                    )
                  ],
                ),
              ),
            ),
          ),
          Container(
            height: MyUtility(context).height,
            width: MyUtility(context).width * 0.40,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('images/venue.png'),
                fit: BoxFit.fill,
              ),
            ),
          ),
        ],
      ),
    );
 */
  }
}

import 'package:weddingsite2/CommonUi/Colors/myColors.dart';
import 'package:weddingsite2/CommonUi/animatedTextLine.dart';
import 'package:weddingsite2/CommonUi/buttons/ghostButtons.dart';
import 'package:weddingsite2/CommonUi/floatingFirefly.dart';
import 'package:weddingsite2/Main_Page/Sections/accomadation.dart';
import 'package:weddingsite2/Main_Page/Sections/geldSection.dart';
import 'package:weddingsite2/Main_Page/Sections/heroSection.dart';
import 'package:weddingsite2/Main_Page/Sections/rsvpSection.dart';
import 'package:weddingsite2/Main_Page/Sections/venueSection.dart';
import 'package:weddingsite2/myutility.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<double> scrollOffsetNotifier = ValueNotifier(0.0);

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {
      scrollOffsetNotifier.value = _scrollController.offset;
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    scrollOffsetNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            HeroSection(),
            Container(
              height: screenHeight,
              width: screenWidth,
              color: const Color.fromARGB(255, 46, 46, 46),
              child: SizedBox(
                height: screenHeight,
                width: screenWidth,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 1,
                      child: Image.asset(
                        'images/foto.png', // Replace with your actual image path
                        fit: BoxFit.cover,
                        filterQuality: FilterQuality.high,
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Stack(
                        children: [
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 40.0,
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Join us as we begin the beautiful journey\nof a lifetime one filled with love, \nlaughter, and the promise of forever.",
                                    style: GoogleFonts.playfairDisplay(
                                      color: const Color.fromARGB(
                                        255,
                                        194,
                                        168,
                                        120,
                                      ),
                                      fontSize: screenWidth / 40,
                                      fontWeight: FontWeight.w200,
                                      height: 1.4,
                                    ),
                                  ),
                                  const SizedBox(height: 35),
                                  Text(
                                    "Our love story may not be the focus—what truly\n matters is the love we share. It is genuine,\n warm, and loyal, rooted in our faith in God. As\n we stand together, we’re not just joining our\n lives, but becoming one in the eyes and hands\n of God. It is His blessing and guidance that lead\n us into this marriage, and His presence that will\n sustain us on the journey ahead.",
                                    style: GoogleFonts.lora(
                                      color: const Color.fromARGB(
                                        255,
                                        219,
                                        219,
                                        219,
                                      ),
                                      fontSize: screenWidth / 75,
                                      height: 1.6,
                                      fontWeight: FontWeight.w200,
                                    ),
                                  ),
                                  const SizedBox(height: 30),
                                  //     GhostButtons(onTap: () {}, text: 'Our Story'),
                                ],
                              ),
                            ),
                          ),
                          ...List.generate(
                            4,
                            (index) => const FloatingFirefly(),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            VenueSection(),
            RsvpSection(),
            GeldSection(),
          ],
        ),
      ),
    );
  }
}

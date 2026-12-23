import 'package:flutter/material.dart';
import 'package:weddingsite2/features/home/mobile/sections/mobile_gift_section.dart';
import 'package:weddingsite2/features/home/mobile/sections/mobile_landing_section.dart';
import 'package:weddingsite2/features/home/mobile/sections/mobile_rsvp_section.dart';
import 'package:weddingsite2/features/home/mobile/sections/mobile_story_section.dart';
import 'package:weddingsite2/features/home/mobile/sections/mobile_venue_section.dart';

class MobileMainPage extends StatelessWidget {
  const MobileMainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Material(
      child: SingleChildScrollView(
        child: Column(
          children: [
            MobileLanding(),
            MobileUs(),
            MobileVenueSection(),
            Mobilersvp(),
            MobileGeldSection(),
          ],
        ),
      ),
    );
  }
}

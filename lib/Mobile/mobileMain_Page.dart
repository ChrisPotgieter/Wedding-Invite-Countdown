import 'package:weddingsite2/Mobile/Sections/mobileAccomadation.dart';
import 'package:weddingsite2/Mobile/Sections/mobileLanding.dart';
import 'package:weddingsite2/Mobile/Sections/mobileRsvp.dart';
import 'package:weddingsite2/Mobile/Sections/mobileUs.dart';
import 'package:weddingsite2/Mobile/Sections/mobileVenueSection.dart';
import 'package:weddingsite2/Mobile/Sections/mobilegeldSection.dart';
import 'package:flutter/material.dart';

class MobileMainPage extends StatefulWidget {
  const MobileMainPage({super.key});

  @override
  State<MobileMainPage> createState() => _MobileMainPageState();
}

class _MobileMainPageState extends State<MobileMainPage> {
  @override
  Widget build(BuildContext context) {
    return Material(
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

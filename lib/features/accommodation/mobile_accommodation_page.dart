import 'package:weddingsite2/shared/widgets/address_clicker.dart';
import 'package:weddingsite2/shared/widgets/hamburger_icon.dart';
import 'package:weddingsite2/core/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MobileAccomadation extends StatefulWidget {
  const MobileAccomadation({super.key});

  @override
  State<MobileAccomadation> createState() => _MobileAccomadationState();
}

class _MobileAccomadationState extends State<MobileAccomadation> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MyUtility(context).height,
      width: MyUtility(context).width,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('images/acc.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Text(
                      'CY',
                      style: GoogleFonts.licorice(
                        color: Colors.white,
                        fontSize: 50,
                      ),
                    ),
                    Spacer(),
                    HamburgerIcon(
                      IconColors: Colors.white,
                      pageTitle: '',
                      pageIndex: 0,
                      type: 'Home',
                    ),
                  ],
                ),
              ),

              AddressClicker(
                title: '@56 Guesthouse',
                description: '56 Korhaan Avenue, Mooiplaats, Pretoria, 0036',
                height: 65,
                width: 45,
                imagePath: 'images/darkTag.png',
                url: "https://www.guesthouse56.com/ourrooms",
                raiting: 4.6,
                km: '0-5 km from venue',
              ),

              AddressClicker(
                title: 'Silver Fig',
                description:
                    'Plot 137 A MooiplaatsGroenpad Road/ Donkerhoek offrampPretoria East',
                height: 65,
                width: 45,
                imagePath: 'images/darkTag.png',
                url: 'https://www.silverfigguesthouse.co.za/rooms/',
                raiting: 4.3,
                km: '0-5 km from venue',
              ),

              AddressClicker(
                title: 'Villa Amor',
                description:
                    '288 Arthur Avenue, Shere, Pretoria East, South Africa',
                height: 65,
                width: 45,
                imagePath: 'images/darkTag.png',
                url: 'https://www.villaamor.co.za/',
                raiting: 4.5,
                km: '5-10 km from venue',
              ),

              AddressClicker(
                title: 'Soetwaters',
                description:
                    'Nel Avenue Plot 8 Rhenosterfontein Road Donkerhoek / Kleinfontein 368JR Pretoria, Rayton, Bronkhorstspruit, 1001',
                height: 65,
                width: 45,
                imagePath: 'images/darkTag.png',
                url: 'https://www.soetwaters.co.za/Rooms.html',
                raiting: 4.8,
                km: '10-15 km from venue',
              ),

              AddressClicker(
                title: 'Wings & Waters',
                description: 'Amber Ave Plot 19/351 Zwavelpoort Pretoria East',
                height: 65,
                width: 45,
                imagePath: 'images/darkTag.png',
                url: 'https://wingsandwater.co.za/',
                raiting: 4.6,
                km: '10-15 km from venue',
              ),

              AddressClicker(
                title: 'Elonda B&B',
                description: '57 Nicklaus St, Silver Lakes Golf Estate, 0081',
                height: 65,
                width: 45,
                imagePath: 'images/darkTag.png',
                url: 'https://www.elonda.co.za/',
                raiting: 4.7,
                km: '15-20 km from venue',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

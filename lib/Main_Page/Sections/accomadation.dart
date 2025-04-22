import 'package:weddingsite2/CommonUi/addressClicker.dart';
import 'package:weddingsite2/CommonUi/iconTextDetail.dart';
import 'package:weddingsite2/Main_Page/Sections/ui/myAppBar.dart';
import 'package:weddingsite2/myutility.dart';
import 'package:flutter/material.dart';

class Accomadation extends StatefulWidget {
  const Accomadation({super.key});

  @override
  State<Accomadation> createState() => _AccomadationState();
}

class _AccomadationState extends State<Accomadation> {
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return Container(
      height: MyUtility(context).height,
      width: MyUtility(context).width,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('images/acc.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyAppBar(type: "ACCOMMODATION"),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AddressClicker(
                title: '@56 Guesthouse',
                description: '56 Korhaan Avenue, Mooiplaats, Pretoria, 0036',
                height: 80,
                width: 60,
                imagePath: 'images/darkTag.png',
                url: "https://www.guesthouse56.com/ourrooms",
                raiting: 4.6,
                km: '0-5 km from venue',
              ),
              SizedBox(width: MyUtility(context).width / 8),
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
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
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
              SizedBox(width: MyUtility(context).width / 8),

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
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AddressClicker(
                title: 'Kamma Frans',
                description: 'Amber Ave Plot 19/351 Zwavelpoort Pretoria East',
                height: 65,
                width: 45,
                imagePath: 'images/darkTag.png',
                url: 'https://www.kammafrans.co.za/',
                raiting: 4.6,
                km: '10-15 km from venue',
              ),
              SizedBox(width: MyUtility(context).width / 8),
              AddressClicker(
                title: 'Wings and Water',
                description: '57 Nicklaus St, Silver Lakes Golf Estate, 0081',
                height: 65,
                width: 45,
                imagePath: 'images/darkTag.png',
                url: 'https://wingsandwater.co.za/',
                raiting: 4.7,
                km: '15-20 km from venue',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

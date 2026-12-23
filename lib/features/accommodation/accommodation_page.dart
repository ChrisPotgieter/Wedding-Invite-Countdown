import 'package:flutter/material.dart';
import 'package:weddingsite2/core/constants/app_assets.dart';
import 'package:weddingsite2/core/utils/screen_utils.dart';
import 'package:weddingsite2/shared/widgets/address_clicker.dart';
import 'package:weddingsite2/shared/widgets/site_app_bar.dart';

class Accomadation extends StatefulWidget {
  const Accomadation({super.key});

  @override
  State<Accomadation> createState() => _AccomadationState();
}

class _AccomadationState extends State<Accomadation> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MyUtility(context).height,
      width: MyUtility(context).width,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppAssets.accommodation),
          fit: BoxFit.cover,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const MyAppBar(type: 'ACCOMMODATION'),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AddressClicker(
                title: '@56 Guesthouse',
                description: '56 Korhaan Avenue, Mooiplaats, Pretoria, 0036',
                height: 80,
                width: 60,
                imagePath: AppAssets.darkTag,
                url: 'https://www.guesthouse56.com/ourrooms',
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
                imagePath: AppAssets.darkTag,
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
                imagePath: AppAssets.darkTag,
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
                imagePath: AppAssets.darkTag,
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
                title: 'Wings and Water',
                description: 'Amber Ave Plot 19/351 Zwavelpoort Pretoria East',
                height: 65,
                width: 45,
                imagePath: AppAssets.darkTag,
                url: 'https://www.kammafrans.co.za/',
                raiting: 4.6,
                km: '10-15 km from venue',
              ),
              SizedBox(width: MyUtility(context).width / 8),
              AddressClicker(
                title: 'Elonda B&B',
                description: '57 Nicklaus St, Silver Lakes Golf Estate, 0081',
                height: 65,
                width: 45,
                imagePath: AppAssets.darkTag,
                url: 'https://www.elonda.co.za/',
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

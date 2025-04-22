import 'dart:async';

import 'package:weddingsite2/CommonUi/Colors/myColors.dart';
import 'package:weddingsite2/CommonUi/floatingFirefly.dart';
import 'package:weddingsite2/CommonUi/hamburgerIcon.dart';
import 'package:weddingsite2/myutility.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MobileLanding extends StatefulWidget {
  const MobileLanding({super.key});

  @override
  State<MobileLanding> createState() => _MobileLandingState();
}

class _MobileLandingState extends State<MobileLanding> {
  late Timer _timer;
  late DateTime _targetDate;
  String _countdownText = '';

  @override
  void initState() {
    super.initState();
    _targetDate = DateTime(2025, 9, 12);
    _startCountdown();
  }

  void _startCountdown() {
    _updateCountdown();
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => _updateCountdown(),
    );
  }

  void _updateCountdown() {
    final now = DateTime.now();
    final diff = _targetDate.difference(now);

    if (diff.isNegative) {
      _countdownText = '00 : 00 : 00 : 00 : 00 : 00';
    } else {
      final totalSeconds = diff.inSeconds;
      final totalMinutes = diff.inMinutes;
      final totalHours = diff.inHours;
      final totalDays = diff.inDays;

      final months = totalDays ~/ 30;
      final weeks = (totalDays % 30) ~/ 7;
      final days = totalDays % 7;
      final hours = totalHours % 24;
      final minutes = totalMinutes % 60;
      final seconds = totalSeconds % 60;

      _countdownText =
          '${_pad(months)} : ${_pad(weeks)} : ${_pad(days)} : ${_pad(hours)} : ${_pad(minutes)} : ${_pad(seconds)}';
    }

    setState(() {});
  }

  String _pad(int value) => value.toString().padLeft(2, '0');

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MyUtility(context).height / 1.3,
      width: MyUtility(context).width,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('images/hero.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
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
                        type: 'Accomadation',
                      ),
                    ],
                  ),
                ),

                SizedBox(height: MyUtility(context).height / 8),
                Text(
                  '12 SEPTEMBER 2025',
                  style: GoogleFonts.cinzelDecorative(
                    color: Mycolors().gold,
                    fontSize: 18,
                    letterSpacing: 2,
                    fontWeight: FontWeight.bold,
                    height: 0.6,
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  'CHRIS & YOLANDIE',
                  style: GoogleFonts.cinzelDecorative(
                    color: Colors.white,
                    fontSize: MyUtility(context).width / 8,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 10),
                Align(
                  alignment: Alignment.center,
                  child: Text(
                    _countdownText,
                    style: GoogleFonts.lora(
                      color: Mycolors().gold,
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                //const SizedBox(height: 10),
                Align(
                  alignment: Alignment.center,
                  child: Text(
                    'MONTHS : WEEKS : DAYS : HOURS : MIN : SEC',
                    style: GoogleFonts.lora(
                      color: Colors.white70,
                      fontSize: 12,
                      letterSpacing: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
          ...List.generate(2, (index) => const FloatingFirefly()),
        ],
      ),
    );
  }
}

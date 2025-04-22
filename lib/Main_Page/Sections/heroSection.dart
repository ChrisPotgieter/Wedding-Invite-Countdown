import 'dart:async';
import 'package:weddingsite2/CommonUi/Colors/myColors.dart';
import 'package:weddingsite2/CommonUi/floatingFirefly.dart';
import 'package:weddingsite2/Main_Page/Sections/ui/myAppBar.dart';
import 'package:weddingsite2/myutility.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HeroSection extends StatefulWidget {
  const HeroSection({super.key});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection> {
  late Timer _timer;
  late DateTime _targetDate;
  String _countdownText = '';

  @override
  void initState() {
    super.initState();
    _targetDate = DateTime(2025, 9, 12);
    _startCountdown();
  }

  //Start timer
  void _startCountdown() {
    _updateCountdown();
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => _updateCountdown(),
    );
  }

  //Update Timer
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
      height: MyUtility(context).height,
      width: MyUtility(context).width,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('images/hero.png'),
          fit: BoxFit.fill,
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                MyAppBar(type: "HOME"),
                const Spacer(),
                Center(
                  child: SizedBox(
                    width: 750,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '12 SEPTEMBER 2025',
                          style: GoogleFonts.cinzelDecorative(
                            color: Mycolors().gold,
                            fontSize: 18,
                            letterSpacing: 2,
                            height: 0.6,
                          ),
                        ),
                        Text(
                          'CHRIS & YOLANDIE',
                          style: GoogleFonts.cinzelDecorative(
                            color: Colors.white,
                            fontSize: 70,
                            letterSpacing: 2,
                          ),
                        ),
                        //const SizedBox(height: 20),
                        Align(
                          alignment: Alignment.center,
                          child: Text(
                            _countdownText,
                            style: GoogleFonts.lora(
                              color: Mycolors().gold,
                              fontSize: 48,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.center,
                          child: Text(
                            'MONTHS : WEEKS : DAYS : HOURS : MINUTES : SECONDS',
                            style: GoogleFonts.lora(
                              color: Colors.white70,
                              fontSize: 16,
                              letterSpacing: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
          ...List.generate(2, (index) => const FloatingFirefly()),
        ],
      ),
    );
  }
}

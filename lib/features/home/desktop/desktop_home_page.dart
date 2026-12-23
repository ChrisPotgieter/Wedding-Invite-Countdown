import 'package:flutter/material.dart';
import 'package:weddingsite2/features/home/desktop/sections/gift_section.dart';
import 'package:weddingsite2/features/home/desktop/sections/hero_section.dart';
import 'package:weddingsite2/features/home/desktop/sections/rsvp_section.dart';
import 'package:weddingsite2/features/home/desktop/sections/story_section.dart';
import 'package:weddingsite2/features/home/desktop/sections/venue_section.dart';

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
    return Scaffold(
      body: SingleChildScrollView(
        controller: _scrollController,
        child: const Column(
          children: [
            HeroSection(),
            StorySection(),
            VenueSection(),
            RsvpSection(),
            GeldSection(),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:weddingsite2/core/theme/app_theme.dart';
import 'package:weddingsite2/core/theme/app_spacing.dart';
import 'package:weddingsite2/core/utils/screen_utils.dart';
import 'package:weddingsite2/features/home/desktop/desktop_home_page.dart';
import 'package:weddingsite2/features/home/mobile/mobile_home_page.dart';

class WeddingApp extends StatelessWidget {
  const WeddingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chris & Yolandie',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const ResponsiveHome(),
    );
  }
}

// Picks mobile or desktop layout from screen width.
class ResponsiveHome extends StatelessWidget {
  const ResponsiveHome({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MyUtility(context).width < AppSpacing.mobileBreakpoint;
    return isMobile ? const MobileMainPage() : const MainPage();
  }
}

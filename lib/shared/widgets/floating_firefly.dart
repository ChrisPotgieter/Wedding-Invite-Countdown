import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:weddingsite2/core/constants/app_assets.dart';
import 'package:weddingsite2/core/utils/screen_utils.dart';

class FloatingFirefly extends StatefulWidget {
  const FloatingFirefly({super.key});

  @override
  State<FloatingFirefly> createState() => _FloatingFireflyState();
}

class _FloatingFireflyState extends State<FloatingFirefly> {
  late double _top;
  late double _left;
  final double _imageSize = 200.0;
  late Timer _timer;
  final Random random = Random();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final size = MediaQuery.of(context).size;
      final double randomHeight = random.nextDouble() * size.height / 3;
      final double randomWidth = random.nextDouble() * size.width;

      setState(() {
        _top = randomHeight.clamp(size.height * 0.4, size.height);
        _left = randomWidth.clamp(size.width * 0.4, size.width);
      });

      _timer = Timer.periodic(const Duration(milliseconds: 1), (_) {
        final random = MyUtility.random;

        setState(() {
          _top += random.nextDouble() * 60 - 30;
          _left += random.nextDouble() * 60 - 30;

          _top = _top.clamp(0.0, size.height - _imageSize);
          _left = _left.clamp(0.0, size.width - _imageSize);
        });
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<Offset>(
      tween: Tween<Offset>(
        begin: Offset(_left, _top),
        end: Offset(_left, _top),
      ),
      duration: const Duration(seconds: 3),
      builder: (context, offset, child) {
        return Positioned(
          left: offset.dx,
          top: offset.dy,
          child: child!,
        );
      },
      child: Image.asset(
        AppAssets.glow,
        width: _imageSize,
        height: _imageSize,
      ),
    );
  }
}

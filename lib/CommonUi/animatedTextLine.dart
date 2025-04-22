import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AnimatedTextLine extends StatelessWidget {
  final String line;
  final int index;
  final ValueListenable<double> scrollOffsetNotifier;
  final double triggerOffset;

  const AnimatedTextLine({
    required this.line,
    required this.index,
    required this.scrollOffsetNotifier,
    required this.triggerOffset,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<double>(
      valueListenable: scrollOffsetNotifier,
      builder: (context, scrollOffset, _) {
        final delay = index * 150;
        final visible = scrollOffset > triggerOffset;
        final opacity = visible ? 1.0 : 0.0;
        final offsetX = visible ? 0.0 : 100.0;

        return TweenAnimationBuilder(
          tween: Tween<double>(begin: offsetX, end: offsetX),
          duration: Duration(milliseconds: 600 + delay),
          curve: Curves.easeOut,
          builder: (context, value, child) {
            return Opacity(
              opacity: opacity,
              child: Transform.translate(
                offset: Offset(value, 0),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Text(
                    line,
                    style: GoogleFonts.lora(
                        color: Colors.white,
                        fontSize: 16,
                        letterSpacing: 2,
                        fontWeight: FontWeight.w400),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

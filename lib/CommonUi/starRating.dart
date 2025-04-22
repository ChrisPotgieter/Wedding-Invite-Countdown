import 'dart:math';
import 'package:flutter/material.dart';
import 'package:weddingsite2/CommonUi/Colors/myColors.dart';

class ShinyFireflyStarsDisplay extends StatefulWidget {
  final int totalStars;
  final double rating; // Now supports decimals!
  final double size;

  const ShinyFireflyStarsDisplay({
    super.key,
    this.totalStars = 5,
    required this.rating,
    this.size = 36.0,
  });

  @override
  State<ShinyFireflyStarsDisplay> createState() =>
      _ShinyFireflyStarsDisplayState();
}

class _ShinyFireflyStarsDisplayState extends State<ShinyFireflyStarsDisplay>
    with TickerProviderStateMixin {
  late final List<AnimationController> _controllers;
  late final List<Animation<double>> _animations;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();

    _controllers = List.generate(widget.totalStars, (index) {
      return AnimationController(
        duration: Duration(seconds: 2 + _random.nextInt(3)),
        vsync: this,
      )..repeat(reverse: true);
    });

    _animations =
        _controllers.map((c) {
          return Tween<double>(
            begin: 0.3,
            end: 1.0,
          ).animate(CurvedAnimation(parent: c, curve: Curves.easeInOut));
        }).toList();
  }

  @override
  void dispose() {
    for (var c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  Color _getRandomGlowColor(int index) {
    final colors = [
      //Mycolors().gold,
      const Color(0xFFFFC107), // amber
    ];
    return colors[index % colors.length];
  }

  Widget _buildStar(int index, double glowLevel) {
    final color = _getRandomGlowColor(index);
    final fullStars = widget.rating.floor();
    final hasHalfStar =
        widget.rating - fullStars >= 0.25 && widget.rating - fullStars <= 0.75;

    if (index < fullStars) {
      // Full glowing star
      return Icon(
        Icons.star_rounded,
        size: widget.size,
        color: color,
        shadows: [
          Shadow(color: color.withOpacity(0.9), blurRadius: glowLevel),
          Shadow(color: color.withOpacity(0.4), blurRadius: glowLevel * 2),
        ],
      );
    } else if (index == fullStars && hasHalfStar) {
      // Half glowing star
      return Stack(
        children: [
          Icon(
            Icons.star_border_rounded,
            size: widget.size,
            color: Colors.grey.shade500,
          ),
          ClipRect(
            clipper: _HalfClipper(),
            child: Icon(
              Icons.star_rounded,
              size: widget.size,
              color: color,
              shadows: [
                Shadow(color: color.withOpacity(0.8), blurRadius: glowLevel),
              ],
            ),
          ),
        ],
      );
    } else {
      // Empty or unlit star
      return Icon(
        Icons.star_border_rounded,
        size: widget.size,
        color: Colors.grey.shade500,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(widget.totalStars, (index) {
        final animation = _animations[index];
        final glow = animation.value * 14 + 4;

        return AnimatedBuilder(
          animation: animation,
          builder: (context, child) {
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              child: _buildStar(index, glow),
            );
          },
        );
      }),
    );
  }
}

class _HalfClipper extends CustomClipper<Rect> {
  @override
  Rect getClip(Size size) {
    return Rect.fromLTRB(0, 0, size.width / 2, size.height);
  }

  @override
  bool shouldReclip(CustomClipper<Rect> oldClipper) => false;
}

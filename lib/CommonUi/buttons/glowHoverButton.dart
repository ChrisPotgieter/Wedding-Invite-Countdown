// class GlowHoverButton extends StatefulWidget {
//   final String text;
//   final VoidCallback onPressed;

//   const GlowHoverButton({
//     Key? key,
//     required this.text,
//     required this.onPressed,
//   }) : super(key: key);

//   @override
//   State<GlowHoverButton> createState() => _GlowHoverButtonState();
// }

// class _GlowHoverButtonState extends State<GlowHoverButton> {
//   bool _isHovered = false;

//   @override
//   Widget build(BuildContext context) {
//     final goldColor = Color.fromRGBO(194, 168, 120, 1); // Your gold color

//     return MouseRegion(
//       onEnter: (_) => setState(() => _isHovered = true),
//       onExit: (_) => setState(() => _isHovered = false),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
//         decoration: BoxDecoration(
//           color: _isHovered ? goldColor : Colors.transparent,
//           borderRadius: BorderRadius.circular(30),
//           border: Border.all(color: goldColor, width: 2),
//           boxShadow: _isHovered
//               ? [
//                   BoxShadow(
//                     color: goldColor.withOpacity(0.7),
//                     blurRadius: 30,
//                     spreadRadius: 10,
//                   )
//                 ]
//               : [],
//         ),
//         child: GestureDetector(
//           onTap: widget.onPressed,
//           child: Text(
//             widget.text,
//             style: TextStyle(
//               color: _isHovered ? Colors.white : goldColor,
//               fontSize: 16,
//               letterSpacing: 1.2,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:weddingsite2/CommonUi/Colors/myColors.dart';
import 'package:flutter/material.dart';

class GlowHoverButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;

  const GlowHoverButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  State<GlowHoverButton> createState() => _GlowHoverButtonState();
}

class _GlowHoverButtonState extends State<GlowHoverButton> {
  bool isHovered = false;
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    // Colors matching your CSS variables
    const glowColor = Color.fromRGBO(238, 180, 95, 1);
    const glowSpreadColor = Color.fromRGBO(244, 182, 95, 1);
    const enhancedGlowColor = Color.fromARGB(255, 231, 206, 255);
    const btnColor = Colors.white;

    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => isPressed = true),
        onTapUp: (_) {
          widget.onPressed();
          setState(() => isPressed = false);
        },
        onTapCancel: () => setState(() => isPressed = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          decoration: BoxDecoration(
            color:
                isHovered ? btnColor : const Color.fromARGB(0, 255, 255, 255),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: glowColor, width: 4),
            boxShadow: [
              BoxShadow(
                color: glowColor,
                blurRadius:
                    isPressed
                        ? 8
                        : isHovered
                        ? 16
                        : 12,
                spreadRadius: 2,
              ),
              BoxShadow(
                color: glowSpreadColor,
                blurRadius:
                    isPressed
                        ? 25
                        : isHovered
                        ? 40
                        : 35,
                spreadRadius:
                    isPressed
                        ? 10
                        : isHovered
                        ? 20
                        : 15,
              ),
              BoxShadow(
                color: glowColor,
                blurRadius: isPressed ? 5 : 12,
                spreadRadius: 3,
                offset: const Offset(0, 0),
              ),
            ],
          ),
          child: Text(
            widget.text,
            style: TextStyle(
              color: Mycolors().gold,
              //isHovered ? btnColor : glowColor,
              fontSize: 15,
              fontWeight: FontWeight.bold,
              shadows: [Shadow(color: glowColor, blurRadius: 8)],
            ),
          ),
        ),
      ),
    );
  }
}

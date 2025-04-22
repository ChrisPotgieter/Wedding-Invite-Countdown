import 'package:weddingsite2/CommonUi/Colors/myColors.dart';
import 'package:weddingsite2/myutility.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GhostButtons extends StatefulWidget {
  final Function() onTap;
  final String text;
  Color? customColor;
  GhostButtons({
    super.key,
    required this.onTap,
    required this.text,
    this.customColor,
  });

  @override
  State<GhostButtons> createState() => _GhostButtonsState();
}

class _GhostButtonsState extends State<GhostButtons> {
  bool _isHovering = false;

  final Color glowColor = const Color(0xFFF9BC67);
  @override
  Widget build(BuildContext context) {
    bool mobile = MyUtility(context).width < 600;
    return InkWell(
      onTap: widget.onTap,
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovering = true),
        onExit: (_) => setState(() => _isHovering = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: mobile ? MyUtility(context).width / 2 : 170,
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: _isHovering ? Color(0xFFFFF4E5) : Colors.transparent,
            boxShadow:
                _isHovering
                    ? [
                      BoxShadow(
                        color: glowColor.withOpacity(0.7),
                        blurRadius: 30,
                        spreadRadius: 10,
                      ),
                      BoxShadow(
                        color: glowColor.withOpacity(0.3),
                        blurRadius: 60,
                        spreadRadius: 30,
                      ),
                    ]
                    : [],
            border: Border.all(
              color: const Color.fromARGB(255, 194, 168, 120),
              width: 2,
            ),
          ),
          child: Center(
            child: Text(
              widget.text,
              style: GoogleFonts.lora(
                fontSize: mobile ? 20 : 16,
                fontWeight: FontWeight.bold,
                color:
                    widget.customColor != null
                        ? Colors.black
                        : _isHovering
                        ? glowColor
                        : Colors.white,
                letterSpacing: 1.2,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

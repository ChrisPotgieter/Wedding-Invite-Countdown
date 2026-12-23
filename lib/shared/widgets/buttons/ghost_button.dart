import 'package:flutter/material.dart';
import 'package:weddingsite2/core/theme/theme.dart';
import 'package:weddingsite2/core/utils/screen_utils.dart';

class GhostButtons extends StatefulWidget {
  final VoidCallback onTap;
  final String text;
  final Color? customColor;

  const GhostButtons({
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

  @override
  Widget build(BuildContext context) {
    final mobile = MyUtility(context).width < AppSpacing.mobileBreakpoint;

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
            color: _isHovering ? AppColors.buttonHoverFill : Colors.transparent,
            boxShadow: _isHovering
                ? [
                    BoxShadow(
                      color: AppColors.fireflyGold.withValues(alpha: 0.7),
                      blurRadius: 30,
                      spreadRadius: 10,
                    ),
                    BoxShadow(
                      color: AppColors.fireflyGold.withValues(alpha: 0.3),
                      blurRadius: 60,
                      spreadRadius: 30,
                    ),
                  ]
                : const [],
            border: Border.all(color: AppColors.softGold, width: 2),
          ),
          child: Center(
            child: Text(
              widget.text,
              style: AppTextStyles.button(
                fontSize: mobile ? 20 : 16,
                color: widget.customColor != null
                    ? AppColors.black
                    : _isHovering
                        ? AppColors.fireflyGold
                        : AppColors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

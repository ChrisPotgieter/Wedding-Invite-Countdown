import 'package:weddingsite2/core/theme/theme.dart';
import 'package:weddingsite2/core/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CheckBoxConfig extends StatefulWidget {
  final String description;
  final bool value;
  final Function checkBoxChange;

  const CheckBoxConfig({
    super.key,
    required this.description,
    required this.value,
    required this.checkBoxChange,
  });

  @override
  State<CheckBoxConfig> createState() => _CheckBoxConfigState();
}

class _CheckBoxConfigState extends State<CheckBoxConfig> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          MyUtility(context).width < 600
              ? EdgeInsets.all(0)
              : EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Checkbox(
            value: widget.value,
            onChanged: (newValue) {
              widget.checkBoxChange();
            },
            activeColor: AppColors.gold,

            side: BorderSide(
              color: AppColors.gold, // Change this to any color you want
              width: 2.0,
            ),
          ),
          const SizedBox(width: 10),
          InkWell(
            onTap: () {
              widget.checkBoxChange();
            },
            child: Text(
              widget.description,
              style: GoogleFonts.playfairDisplay(
                fontSize:
                    MyUtility(context).width < 600
                        ? 15
                        : MyUtility(context).width / 95,
                color: const Color.fromARGB(255, 27, 27, 27),
                fontWeight: widget.value ? FontWeight.bold : FontWeight.w500,
                letterSpacing: 2,
              ),
              textAlign: TextAlign.center,
              softWrap: true,
            ),
          ),
        ],
      ),
    );
  }
}

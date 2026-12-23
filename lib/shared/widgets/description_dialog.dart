import 'package:weddingsite2/shared/widgets/buttons/ghost_button.dart';
import 'package:weddingsite2/core/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DescriptionDialog extends StatefulWidget {
  String description;
  Function closeDialog;
  DescriptionDialog({
    super.key,
    required this.description,
    required this.closeDialog,
  });

  @override
  State<DescriptionDialog> createState() => _DescriptionDialogState();
}

class _DescriptionDialogState extends State<DescriptionDialog> {
  @override
  Widget build(BuildContext context) {
    bool mobile = MyUtility(context).width < 600;
    return Container(
      width: MyUtility(context).width / 3,
      height:
          mobile
              ? MyUtility(context).height / 2.5
              : MyUtility(context).height / 3,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 43, 43, 43).withOpacity(0.8),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Spacer(),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 15),
                  Text(
                    'CY',
                    style: GoogleFonts.licorice(
                      color: Colors.white,
                      fontSize: 40,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    widget.description,
                    style: GoogleFonts.lora(color: Colors.white, fontSize: 20),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 15),
                  GhostButtons(
                    onTap: () {
                      widget.closeDialog();
                    },
                    text: "Ok",
                  ),
                ],
              ),
              Spacer(),
              InkWell(
                onTap: () {
                  widget.closeDialog();
                },
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Text(
                    "X",
                    style: GoogleFonts.licorice(
                      color: Colors.white,
                      fontSize: 30,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 15),
        ],
      ),
    );
  }
}

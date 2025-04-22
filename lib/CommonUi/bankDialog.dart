import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart' show GoogleFonts;
import 'package:weddingsite2/CommonUi/buttons/ghostButtons.dart';
import 'package:weddingsite2/myutility.dart';

class BankDialog extends StatefulWidget {
  Function closeDialog;
  BankDialog({super.key, required this.closeDialog});

  @override
  State<BankDialog> createState() => _BankDialogState();
}

class _BankDialogState extends State<BankDialog> {
  @override
  Widget build(BuildContext context) {
    bool mobile = MyUtility(context).width < 600;
    return Container(
      width: mobile ? MyUtility(context).width : MyUtility(context).width / 2,
      height:
          mobile
              ? MyUtility(context).height / 1.2
              : MyUtility(context).height / 1.5,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 43, 43, 43).withOpacity(0.8),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: mobile ? EdgeInsets.all(0) : EdgeInsets.all(15.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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

                    SizedBox(
                      width:
                          mobile
                              ? MyUtility(context).width / 1.5
                              : MyUtility(context).width / 2.5,
                      child: Text(
                        "Thank you so much for your generous wedding gift. We truly appreciate your kindness and support as we begin this new chapter together. Please add your name as the reference, then we know who to thank.",
                        style: GoogleFonts.lora(
                          color: Colors.white,
                          fontSize: mobile ? 16 : 20,
                          fontWeight: FontWeight.w200,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(height: 8),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Account Name: ",
                          style: GoogleFonts.lora(
                            color: Colors.white,
                            fontSize: mobile ? 16 : 20,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.start,
                        ),
                        Text(
                          "Yolandie Smit",
                          style: GoogleFonts.lora(
                            color: Colors.white,
                            fontSize: mobile ? 16 : 20,
                          ),
                          textAlign: TextAlign.start,
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Bank: ",
                          style: GoogleFonts.lora(
                            color: Colors.white,
                            fontSize: mobile ? 16 : 20,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.start,
                        ),
                        Text(
                          "FNB Savings Account",
                          style: GoogleFonts.lora(
                            color: Colors.white,
                            fontSize: mobile ? 16 : 20,
                          ),
                          textAlign: TextAlign.start,
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Account Number: ",
                          style: GoogleFonts.lora(
                            color: Colors.white,
                            fontSize: mobile ? 16 : 20,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.start,
                        ),
                        Text(
                          "62548653098",
                          style: GoogleFonts.lora(
                            color: Colors.white,
                            fontSize: mobile ? 16 : 20,
                          ),
                          textAlign: TextAlign.start,
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Branch Number: ",
                          style: GoogleFonts.lora(
                            color: Colors.white,
                            fontSize: mobile ? 16 : 20,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.start,
                        ),
                        Text(
                          "250655",
                          style: GoogleFonts.lora(
                            color: Colors.white,
                            fontSize: mobile ? 16 : 20,
                          ),
                          textAlign: TextAlign.start,
                        ),
                      ],
                    ),

                    SizedBox(height: 25),
                    GhostButtons(
                      onTap: () {
                        widget.closeDialog();
                      },
                      text: "Ok",
                    ),
                  ],
                ),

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
      ),
    );
  }
}

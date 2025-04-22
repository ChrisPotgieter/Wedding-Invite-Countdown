import 'package:weddingsite2/CommonUi/Colors/myColors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyTextField extends StatelessWidget {
  final TextEditingController inputController;
  final String hintText;
  final String? Function(String?)? validator;

  const MyTextField({
    Key? key,
    required this.inputController,
    required this.hintText,
    this.validator,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            offset: const Offset(12, 26),
            blurRadius: 50,
            spreadRadius: 0,
            color: Colors.grey.withOpacity(.1),
          ),
        ],
      ),
      child: TextFormField(
        validator: validator ?? (value) => null,
        controller: inputController,
        onChanged: (value) {
          //Do something wi
        },
        keyboardType: TextInputType.emailAddress,
        cursorColor: const Color.fromARGB(255, 27, 27, 27),
        style: const TextStyle(
          fontSize: 14,
          color: Color.fromARGB(255, 27, 27, 27),
        ),
        decoration: InputDecoration(
          filled: true,
          hintText: hintText,
          hintStyle: GoogleFonts.playfairDisplay(
            color: const Color.fromARGB(255, 27, 27, 27),
            fontWeight: FontWeight.w600,
            letterSpacing: 2,
          ),
          fillColor: Colors.transparent,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 0.0,
            horizontal: 20.0,
          ),
          border: UnderlineInputBorder(
            borderSide: BorderSide(color: Mycolors().gold, width: 2.0),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Mycolors().gold, width: 2.0),
          ),
          errorBorder: const UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.red, width: 2.0),
          ),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Mycolors().gold, width: 2.0),
          ),
        ),
      ),
    );
  }
}

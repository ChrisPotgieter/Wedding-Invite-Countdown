import 'package:url_launcher/url_launcher.dart';
import 'package:weddingsite2/CommonUi/Colors/myColors.dart';
import 'package:weddingsite2/CommonUi/buttons/ghostButtons.dart';
import 'package:weddingsite2/CommonUi/checkBoxConfig.dart';
import 'package:weddingsite2/CommonUi/descriptionDialog.dart';
import 'package:weddingsite2/CommonUi/floatingFirefly.dart';
import 'package:weddingsite2/CommonUi/iconTextDetail.dart';
import 'package:weddingsite2/CommonUi/myTextField.dart';
import 'package:weddingsite2/myutility.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:web/web.dart' as web;
import '../../models/rsvp_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class RsvpSection extends StatefulWidget {
  const RsvpSection({super.key});

  @override
  State<RsvpSection> createState() => _RsvpSectionState();
}

class _RsvpSectionState extends State<RsvpSection> {
  //var
  final rsvp = RsvpModel();
  var yesValue = false;
  var noValue = false;
  var alcoholOption = false;
  var toWho = "";
  final _rsvpFormKey = GlobalKey<FormState>();

  @override
  void dispose() {
    rsvp.emailController.dispose(); // ✅ Clean up
    super.dispose();
  }

  //Update rsvpValue state
  getYesRsvpValue() {
    setState(() {
      noValue = false;
      if (yesValue == true) {
        yesValue = false;
      } else {
        yesValue = true;
      }

      rsvp.rsvpValue = true;
    });
  }

  getNoRsvpValue() {
    setState(() {
      yesValue = false;
      if (noValue == true) {
        noValue = false;
      } else {
        noValue = true;
      }

      rsvp.rsvpValue = false;
    });
  }

  //Update alcoholOption state
  getAlcoholOptionValue() {
    setState(() {
      alcoholOption = !alcoholOption;
      rsvp.alcoholValue = !alcoholOption;
    });
  }

  //Send response
  updateInviteResponse() {
    if (yesValue == false && noValue == false) {
      popup("Please select a Yes or No\nThank you !");
      return;
    } else {
      addUser();
      return;
    }
  }

  void getUrlParams() {
    var url = web.window.location.href;
    var trimmedString = url.substring(url.lastIndexOf('/') + 1);
    setState(() {
      toWho = trimmedString;
    });
  }

  Future<void> addUser() async {
    CollectionReference guests = FirebaseFirestore.instance.collection(
      'guests',
    );

    QuerySnapshot querySnapshot =
        await guests.where('name', isEqualTo: toWho).limit(1).get();

    try {
      if (querySnapshot.docs.isNotEmpty) {
        DocumentReference docRef = FirebaseFirestore.instance
            .collection('guests')
            .doc(querySnapshot.docs[0].id);
        DocumentSnapshot doc = await docRef.get();
        await docRef
            .set({
              'name': toWho,
              'yes': yesValue,
              'no': noValue,
              'alcohol': alcoholOption,
            })
            .then((_) {
              popup("Thank you for updating your RSVP.");
            });
      } else {
        await guests
            .add({
              'name': toWho,
              'yes': yesValue,
              'no': noValue,
              'alcohol': alcoholOption,
            })
            .then((_) {
              popup("Thank you for submitting your RSVP.");
            });
      }
    } catch (error) {
      print("Could not send RSVP: $error");
    }
  }

  final Uri _url = Uri.parse(
    "https://www.google.com/maps/place/Esperanza+Wedding+Venue/@-25.793896,28.410718,17z/data=!3m1!4b1!4m6!3m5!1s0x1e955beb7c3b8eab:0x278deb76a61effdb!8m2!3d-25.793896!4d28.410718!16s%2Fg%2F11ggr4z0xg?entry=ttu&g_ep=EgoyMDI1MDQyMy4wIKXMDSoASAFQAw%3D%3D",
  );
  Future<void> _launchUrl() async {
    if (!await launchUrl(_url)) {
      throw Exception('Could not launch $_url');
    }
  }

  @override
  void initState() {
    getUrlParams();
    super.initState();
  }

  Future popup(description) => showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.white.withOpacity(0.5),
        child: DescriptionDialog(
          closeDialog: () => Navigator.pop(context),
          description: description,
        ),
      );
    },
  );
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MyUtility(context).height,
      width: MyUtility(context).width,
      color: const Color.fromARGB(255, 46, 46, 46),
      child: Stack(
        children: [
          FloatingFirefly(),
          SizedBox(
            height: MyUtility(context).height,
            width: MyUtility(context).width,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: MyUtility(context).width * 0.05,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    height: MyUtility(context).height * 0.90,
                    width: MyUtility(context).width * 0.40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Color.fromRGBO(245, 245, 220, 1),
                    ),
                    child: Form(
                      key: _rsvpFormKey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            'RSVP',
                            style: GoogleFonts.playfairDisplay(
                              color: Mycolors().gold,
                              fontSize: MyUtility(context).width / 45,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 15),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                'Hi',
                                style: GoogleFonts.playfairDisplay(
                                  color: const Color.fromARGB(255, 46, 46, 46),
                                  fontSize: MyUtility(context).width / 76,
                                ),
                              ),
                              Text(
                                ' ${toWho} ,',
                                style: GoogleFonts.playfairDisplay(
                                  color: Colors.black,
                                  fontSize: MyUtility(context).width / 76,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 15),
                          Text(
                            "We're getting married and would be",
                            style: GoogleFonts.playfairDisplay(
                              color: const Color.fromARGB(255, 46, 46, 46),
                              fontSize: MyUtility(context).width / 76,
                            ),
                          ),
                          SizedBox(height: 15),
                          Text(
                            "thrilled to have you celebrate with us!",
                            style: GoogleFonts.playfairDisplay(
                              color: const Color.fromARGB(255, 46, 46, 46),
                              fontSize: MyUtility(context).width / 76,
                            ),
                          ),
                          SizedBox(height: 15),
                          Text(
                            "Let us know if you’ll be able to join - we ",
                            style: GoogleFonts.playfairDisplay(
                              color: const Color.fromARGB(255, 46, 46, 46),
                              fontSize: MyUtility(context).width / 76,
                            ),
                          ),
                          SizedBox(height: 15),
                          Text(
                            "truly hope you can!",
                            style: GoogleFonts.playfairDisplay(
                              color: const Color.fromARGB(255, 46, 46, 46),
                              fontSize: MyUtility(context).width / 76,
                            ),
                          ),
                          SizedBox(height: 15),
                          SizedBox(height: 15),
                          Text(
                            'Will You be attending ?',
                            style: GoogleFonts.playfairDisplay(
                              color: const Color.fromARGB(255, 27, 27, 27),
                              fontWeight: FontWeight.bold,
                              fontSize: MyUtility(context).width / 76,
                              letterSpacing: 2,
                            ),
                          ),
                          SizedBox(height: 8),
                          CheckBoxConfig(
                            description: "Yes! Count me in!",
                            value: yesValue,
                            checkBoxChange: getYesRsvpValue,
                          ),
                          CheckBoxConfig(
                            description: "Unfortunately, no.",
                            value: noValue,
                            checkBoxChange: getNoRsvpValue,
                          ),
                          SizedBox(height: 30),
                          CheckBoxConfig(
                            description:
                                "I prefer my champagne the fun way: \nAlcohol free!",
                            value: alcoholOption,
                            checkBoxChange: getAlcoholOptionValue,
                          ),
                          SizedBox(height: 10),
                          GhostButtons(
                            customColor: Colors.black,
                            onTap: () {
                              updateInviteResponse();
                            },
                            text: 'Send',
                          ),
                        ],
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'The celebration event will be held on\n\n',
                        style: GoogleFonts.playfairDisplay(
                          color: Mycolors().gold,
                          fontSize: 30,
                        ),
                      ),
                      IconTextDetail(
                        title: '12 SEPTEMBER 2025',
                        description: 'When will the event take place',
                        height: MyUtility(context).height * 0.05,
                        width: MyUtility(context).width * 0.05,
                        imagePath: 'images/calender.png',
                      ),
                      IconTextDetail(
                        title: '02:30 PM',
                        description:
                            'Arrival: 2:30pm | Ceremony begins at 3:00pm',
                        height: MyUtility(context).height * 0.05,
                        width: MyUtility(context).width * 0.05,
                        imagePath: 'images/time.png',
                      ),
                      IconTextDetail(
                        title: 'Esperanza wedding venue Pretoria, South Africa',
                        description: 'Drive safe',
                        height: MyUtility(context).height * 0.05,
                        width: MyUtility(context).width * 0.05,
                        imagePath: 'images/tag.png',
                        view: _launchUrl,
                      ),
                      IconTextDetail(
                        title: 'RSVP before',
                        description: '31 July 2025',
                        height: MyUtility(context).height * 0.05,
                        width: MyUtility(context).width * 0.05,
                        imagePath: 'images/time.png',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:web/web.dart' as web;
import 'package:weddingsite2/core/constants/app_assets.dart';
import 'package:weddingsite2/core/constants/wedding_info.dart';
import 'package:weddingsite2/core/theme/theme.dart';
import 'package:weddingsite2/core/utils/screen_utils.dart';
import 'package:weddingsite2/features/guests/guest_list_page.dart';
import 'package:weddingsite2/models/rsvp_model.dart';
import 'package:weddingsite2/shared/widgets/buttons/ghost_button.dart';
import 'package:weddingsite2/shared/widgets/checkbox_config.dart';
import 'package:weddingsite2/shared/widgets/description_dialog.dart';
import 'package:weddingsite2/shared/widgets/floating_firefly.dart';
import 'package:weddingsite2/shared/widgets/icon_text_detail.dart';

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

  final Uri _url = Uri.parse(WeddingInfo.mapsUrl);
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
      color: AppColors.charcoal,
      child: Stack(
        children: [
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
                      color: AppColors.cream,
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
                              color: AppColors.gold,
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
                                  color: AppColors.charcoal,
                                  fontSize: MyUtility(context).width / 76,
                                ),
                              ),
                              InkWell(
                                mouseCursor: MouseCursor.defer,
                                onTap: () {
                                  if (toWho == "GuestList") {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder:
                                            (context) =>
                                                Material(child: GuestList()),
                                      ),
                                    );
                                  } else {}
                                },
                                child: Text(
                                  ' ${toWho} ,',
                                  style: GoogleFonts.playfairDisplay(
                                    color: Colors.black,
                                    fontSize: MyUtility(context).width / 76,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 15),
                          Text(
                            "We're getting married and would be",
                            style: GoogleFonts.playfairDisplay(
                              color: AppColors.charcoal,
                              fontSize: MyUtility(context).width / 76,
                            ),
                          ),
                          SizedBox(height: 15),
                          Text(
                            "thrilled to have you celebrate with us!",
                            style: GoogleFonts.playfairDisplay(
                              color: AppColors.charcoal,
                              fontSize: MyUtility(context).width / 76,
                            ),
                          ),
                          SizedBox(height: 15),
                          Text(
                            "Let us know if you’ll be able to join - we ",
                            style: GoogleFonts.playfairDisplay(
                              color: AppColors.charcoal,
                              fontSize: MyUtility(context).width / 76,
                            ),
                          ),
                          SizedBox(height: 15),
                          Text(
                            "truly hope you can!",
                            style: GoogleFonts.playfairDisplay(
                              color: AppColors.charcoal,
                              fontSize: MyUtility(context).width / 76,
                            ),
                          ),
                          SizedBox(height: 15),
                          SizedBox(height: 15),
                          Text(
                            'Will You be attending ?',
                            style: GoogleFonts.playfairDisplay(
                              color: AppColors.nearBlack,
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
                        'Wedding Information:\n\n',
                        style: GoogleFonts.playfairDisplay(
                          color: AppColors.gold,
                          fontSize: 30,
                        ),
                      ),
                      IconTextDetail(
                        title: '12 September 2025',
                        description: 'When will the event take place',
                        height: MyUtility(context).height * 0.05,
                        width: MyUtility(context).width * 0.05,
                        imagePath: AppAssets.calendar,
                      ),
                      IconTextDetail(
                        title: '02:30pm | Ceremony begins at 3:00pm',
                        description:
                            'Guests can join from 01:00pm - Bar will be open',
                        height: MyUtility(context).height * 0.05,
                        width: MyUtility(context).width * 0.05,
                        imagePath: AppAssets.time,
                      ),
                      IconTextDetail(
                        title: 'Esperanza wedding venue Pretoria, South Africa',
                        description: 'Click here for directions',
                        height: MyUtility(context).height * 0.05,
                        width: MyUtility(context).width * 0.05,
                        imagePath: AppAssets.tag,
                        view: _launchUrl,
                      ),
                      IconTextDetail(
                        title: 'RSVP before',
                        description: '31 July 2025',
                        height: MyUtility(context).height * 0.05,
                        width: MyUtility(context).width * 0.05,
                        imagePath: AppAssets.time,
                      ),
                      IconTextDetail(
                        title: 'Dress Code',
                        description: 'Semi-Formal',
                        height: MyUtility(context).height * 0.05,
                        width: MyUtility(context).width * 0.05,
                        imagePath: AppAssets.tie,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          ...List.generate(4, (index) => const FloatingFirefly()),
        ],
      ),
    );
  }
}

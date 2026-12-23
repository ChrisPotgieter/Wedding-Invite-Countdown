import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:weddingsite2/shared/widgets/buttons/ghost_button.dart';
import 'package:weddingsite2/shared/widgets/checkbox_config.dart';
import 'package:weddingsite2/shared/widgets/description_dialog.dart';
import 'package:weddingsite2/shared/widgets/floating_firefly.dart';
import 'package:weddingsite2/shared/widgets/icon_text_detail.dart';
import 'package:weddingsite2/features/guests/guest_list_page.dart';
import 'package:weddingsite2/models/rsvp_model.dart';
import 'package:weddingsite2/core/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:weddingsite2/core/constants/app_assets.dart';
import 'package:weddingsite2/core/constants/wedding_info.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:web/web.dart' as web;

import 'package:weddingsite2/core/theme/theme.dart';

class Mobilersvp extends StatefulWidget {
  const Mobilersvp({super.key});

  @override
  State<Mobilersvp> createState() => _MobilersvpState();
}

class _MobilersvpState extends State<Mobilersvp> {
  //var
  final rsvp = RsvpModel();
  var yesValue = false;
  var noValue = false;
  var alcoholOption = false;
  final _rsvpFormKey = GlobalKey<FormState>();
  var toWho = "";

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
              popup("Thank you for updating\n your RSVP.");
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
              popup("Thank you for submitting\n your RSVP.");
            });
      }
    } catch (error) {
      print("Could not send RSVP: $error");
    }
  }

  void getUrlParams() {
    var url = web.window.location.href;
    var trimmedString = url.substring(url.lastIndexOf('/') + 1);
    setState(() {
      toWho = trimmedString;
    });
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
      width: MyUtility(context).width,
      color: AppColors.charcoal,
      child: Stack(
        children: [
          ...List.generate(3, (index) => const FloatingFirefly()),
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Wedding Information:',
                  style: GoogleFonts.playfairDisplay(
                    color: AppColors.gold,
                    fontSize: 22,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 15),

                IconTextDetail(
                  title: '12 September 2025',
                  description: 'When will the event take place',
                  height: MyUtility(context).height * 0.08,
                  width: MyUtility(context).width * 0.08,
                  imagePath: AppAssets.calendar,
                ),
                SizedBox(height: 10),
                IconTextDetail(
                  title: '02:30pm | Ceremony \nbegins at 3:00pm',
                  description:
                      'Guests can join from 01:00pm\n - Bar will be open',
                  height: MyUtility(context).height * 0.10,
                  width: MyUtility(context).width * 0.10,
                  imagePath: AppAssets.time,
                ),
                SizedBox(height: 10),
                IconTextDetail(
                  title: 'Esperanza wedding venue\n Pretoria, South Africa',
                  description: 'Click here for directions',
                  height: MyUtility(context).height * 0.08,
                  width: MyUtility(context).width * 0.08,
                  imagePath: AppAssets.tag,
                  view: _launchUrl,
                ),
                SizedBox(height: 10),
                IconTextDetail(
                  title: 'RSVP before',
                  description: '31 July 2025',
                  height: MyUtility(context).height * 0.10,
                  width: MyUtility(context).width * 0.1,
                  imagePath: AppAssets.time,
                ),
                SizedBox(height: 10),
                IconTextDetail(
                  title: 'Dress Code',
                  description: 'Semi-Formal',
                  height: MyUtility(context).height * 0.08,
                  width: MyUtility(context).width * 0.08,
                  imagePath: AppAssets.tie,
                ),
                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Container(
                    width: MyUtility(context).width,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: AppColors.cream,
                    ),
                    child: Form(
                      key: _rsvpFormKey,
                      child: Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              'RSVP',
                              style: GoogleFonts.playfairDisplay(
                                color: AppColors.gold,
                                fontSize: 25,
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
                                    color: const Color.fromARGB(
                                      255,
                                      46,
                                      46,
                                      46,
                                    ),
                                    fontSize: 18,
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
                                      fontSize: 18,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              "We're getting married and would be",
                              style: GoogleFonts.playfairDisplay(
                                color: AppColors.charcoal,
                                fontSize: 18,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            Text(
                              "thrilled to have you celebrate with us!",
                              style: GoogleFonts.playfairDisplay(
                                color: AppColors.charcoal,
                                fontSize: 18,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            Text(
                              "Let us know if you’ll be able to join - we ",
                              style: GoogleFonts.playfairDisplay(
                                color: AppColors.charcoal,
                                fontSize: 18,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            Text(
                              "truly hope you can!",
                              style: GoogleFonts.playfairDisplay(
                                color: AppColors.charcoal,
                                fontSize: 18,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 15),
                            Text(
                              'Will You be attending ?',
                              style: GoogleFonts.playfairDisplay(
                                color: AppColors.nearBlack,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 2,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            CheckBoxConfig(
                              description: "Yes! Count me in!",
                              value: yesValue,
                              checkBoxChange: getYesRsvpValue,
                            ),
                            SizedBox(height: 10),
                            CheckBoxConfig(
                              description: "Unfortunately, no.",
                              value: noValue,
                              checkBoxChange: getNoRsvpValue,
                            ),
                            SizedBox(height: 30),
                            CheckBoxConfig(
                              description:
                                  "I prefer my champagne the \nfun way: \nAlcohol free!",
                              value: alcoholOption,
                              checkBoxChange: getAlcoholOptionValue,
                            ),
                            SizedBox(height: 30),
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
                  ),
                ),
              ],
            ),
          ),
          ...List.generate(1, (index) => const FloatingFirefly()),
        ],
      ),
    );
  }
}

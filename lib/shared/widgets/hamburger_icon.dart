import 'dart:async';

import 'package:weddingsite2/shared/widgets/buttons/ghost_button.dart';
import 'package:weddingsite2/features/accommodation/mobile_accommodation_page.dart';
import 'package:weddingsite2/features/home/mobile/mobile_home_page.dart';
import 'package:weddingsite2/core/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HamburgerIcon extends StatefulWidget {
  Color IconColors;
  String pageTitle;
  double pageIndex;
  String type;
  HamburgerIcon({
    super.key,
    required this.IconColors,
    required this.pageTitle,
    required this.pageIndex,
    required this.type,
  });

  @override
  State<HamburgerIcon> createState() => _HamburgerIconState();
}

class _HamburgerIconState extends State<HamburgerIcon> {
  double upperRotateValue = 0;
  double bottomRotateValue = 0;
  double middleLineMovement = 0;
  double opacity = 1.0;

  bool isPLayed = false;
  void startAnimation() {
    setState(() {
      if (!isPLayed) {
        opacity = 0.0;
        upperRotateValue = 3.25 / 4;
        bottomRotateValue = -3.25 / 4;
        middleLineMovement = -50;
      } else {
        opacity = 1.0;
        upperRotateValue = 0;
        bottomRotateValue = 0;
        middleLineMovement = 0;
      }
      isPLayed = !isPLayed;
    });
  }

  @override
  Widget build(BuildContext context) {
    var width = MyUtility(context).width;

    Future mobileMenu() => showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.white.withOpacity(0.5),
          child: MobilePopup(
            closeDialog: () => Navigator.pop(context),
            pageIndex: widget.pageIndex,
            type: widget.type,
          ),
        );
      },
    );
    return Row(
      children: [
        Visibility(visible: isPLayed && width > 600, child: Row(children: [])),
        Visibility(visible: !isPLayed, child: Row(children: [])),
        InkWell(
          onTap: () {
            if (width < 600) {
              mobileMenu();
            } else {
              startAnimation();
            }
          },
          child: Container(
            height: 40,
            width: 37,
            child: Column(
              children: [
                TweenAnimationBuilder(
                  tween: Tween<double>(
                    begin: 0,
                    end: bottomRotateValue,
                  ), // Explicitly specify the type as double
                  duration: Duration(milliseconds: 500),
                  builder:
                      (_, double val, child) =>
                          Transform.rotate(angle: val, child: child),
                  child: Container(
                    width: double.infinity,
                    height: 6,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(25)),
                      color: widget.IconColors,
                    ),
                  ),
                ),
                SizedBox(height: 5),
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: middleLineMovement),
                  duration: Duration(milliseconds: 500),
                  builder:
                      (_, val, child) => Transform.translate(
                        offset: Offset(val, 0),
                        child: child,
                      ),
                  child: AnimatedOpacity(
                    opacity: opacity,
                    duration: Duration(milliseconds: 500),
                    child: Container(
                      width: double.infinity,
                      height: 6,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(25)),
                        color: widget.IconColors,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 5),
                TweenAnimationBuilder(
                  tween: Tween<double>(
                    begin: 0,
                    end: bottomRotateValue,
                  ), // Explicitly specify the type as double
                  duration: Duration(milliseconds: 500),
                  builder:
                      (_, double val, child) =>
                          Transform.rotate(angle: val, child: child),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(25)),
                      color: widget.IconColors,
                    ),
                    width: double.infinity,
                    height: 6,
                  ),
                ),
                SizedBox(height: 5),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class MenuItem extends StatefulWidget {
  final String text;
  final Duration fadeDuration;
  final double itemIndex;
  final double menuItemNumber;
  final Widget page;
  const MenuItem({
    Key? key,
    required this.text,
    required this.fadeDuration,
    required this.itemIndex,
    required this.menuItemNumber,
    required this.page,
  }) : super(key: key);

  @override
  State<MenuItem> createState() => _MenuItemState();
}

class _MenuItemState extends State<MenuItem> {
  double _opacity = 0.0;

  @override
  void initState() {
    super.initState();
    _startFadeIn();
  }

  void _startFadeIn() {
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _opacity = 1.0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    var width = MyUtility(context).width;
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (_, __, ___) => widget.page,
            transitionsBuilder: (_, animation, __, child) {
              return SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(-1, 0),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              );
            },
          ),
        );
      },
      child: AnimatedOpacity(
        duration: widget.fadeDuration,
        opacity: _opacity,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(0, 0, 15, 0),
          child: Text(
            width < 600 ? "" : widget.text,
            style: GoogleFonts.inter(
              color:
                  width < 600
                      ? Colors.black
                      : const Color.fromARGB(255, 255, 255, 255),
              fontSize: width < 600 ? 25 : 35,
              fontWeight:
                  widget.itemIndex != widget.menuItemNumber
                      ? FontWeight.w100
                      : FontWeight.bold,
              shadows: <Shadow>[
                /* Shadow(
                    offset: Offset(10.0, 10.0),
                    blurRadius: 2.0,
                    color: Color.fromARGB(124, 0, 0, 0),
                  ),*/
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MobilePopup extends StatefulWidget {
  Function closeDialog;
  double pageIndex;
  String type;
  MobilePopup({
    super.key,
    required this.closeDialog,
    required this.pageIndex,
    required this.type,
  });

  @override
  State<MobilePopup> createState() => _MobilePopupState();
}

class _MobilePopupState extends State<MobilePopup> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MyUtility(context).height / 3,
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
                      fontSize: 50,
                    ),
                  ),
                  SizedBox(height: 15),
                  GhostButtons(
                    onTap: () {
                      widget.type == "Home"
                          ? Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) =>
                                      Material(child: MobileMainPage()),
                            ),
                          )
                          : Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) =>
                                      Material(child: MobileAccomadation()),
                            ),
                          );
                    },
                    text: widget.type,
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

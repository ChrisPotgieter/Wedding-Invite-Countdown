import 'dart:math';

import 'package:flutter/material.dart';

class MyUtility {
  final BuildContext context;

  MyUtility(this.context);

  double get height => MediaQuery.of(context).size.height;
  double get width => MediaQuery.of(context).size.width;

  static final random = Random();
}

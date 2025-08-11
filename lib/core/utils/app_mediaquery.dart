import 'package:flutter/material.dart';

class SizeUtils {
  static double screenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  static double screenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  static double blockWidth(BuildContext context, {int blocks = 100}) {
    return screenWidth(context) / blocks;
  }

  static double blockHeight(BuildContext context, {int blocks = 100}) {
    return screenHeight(context) / blocks;
  }
}

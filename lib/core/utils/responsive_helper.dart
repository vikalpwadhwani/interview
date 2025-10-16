import 'package:demo/core/constants/app_constant.dart';
import 'package:flutter/material.dart';

class ResponsiveHelper{
  static bool isMobile(BuildContext context){
    return MediaQuery.of(context).size.width < AppConstants.mobileMaxWidth;
  }
  static bool isTablet(BuildContext context){
    final width = MediaQuery.of(context).size.width;
    return width >= AppConstants.mobileMaxWidth && width < AppConstants.tabletMaxWidth;
  }
   static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= AppConstants.tabletMaxWidth;
  }
static double getResponsiveFontSize(BuildContext context, double baseFontSize) {
    if (isMobile(context)) {
      return baseFontSize;
    } else if (isTablet(context)) {
      return baseFontSize * 1.2;
    } else {
      return baseFontSize * 1.4;
    }
  }

  static double getResponsiveWidth(BuildContext context, double percentage) {
    return MediaQuery.of(context).size.width * percentage;
  }

  static double getResponsiveHeight(BuildContext context, double percentage) {
    return MediaQuery.of(context).size.height * percentage;
  }

  static EdgeInsets getResponsivePadding(BuildContext context) {
    if (isMobile(context)) {
      return const EdgeInsets.all(16);
    } else if (isTablet(context)) {
      return const EdgeInsets.all(24);
    } else {
      return const EdgeInsets.all(32);
    }
  }

  static int getCrossAxisCount(BuildContext context) {
    if (isMobile(context)) {
      return 2;
    } else if (isTablet(context)) {
      return 3;
    } else {
      return 4;
    }
  }
}
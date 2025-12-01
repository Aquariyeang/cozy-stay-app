import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyHelperFunction {
  static bool isDarkMode(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark ? true : false;
  }

  static double getDiscountPrice(double discountPercentage, double fullPrice) {
    if (discountPercentage == 0) {
      return fullPrice;
    }
    return fullPrice - (discountPercentage * fullPrice / 100);
  }

  static String getMonthName(int month) {
    const months = [
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December",
    ];
    return months[month - 1];
  }
}

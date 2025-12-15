import 'package:cozy_stay/core/utils/constants/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../routes/routes.dart';
import '../constants/navigation_id.dart';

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

  static Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case "pending":
        return MyColor.orange;
      case "completed":
        return MyColor.green;
      case "canceled":
        return MyColor.red;
      default:
        return Colors.blue;
    }
  }

  static String routeForNavId(int? id) {
    switch (id) {
      case MyNavIDs.home:
        return MyRoute.home;
      case MyNavIDs.booking:
        return MyRoute.booking;
      case MyNavIDs.profile:
        return MyRoute.profile;
      default:
        return MyRoute.home;
    }
  }
}

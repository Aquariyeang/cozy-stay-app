import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

import '../../widgets/dialogs/error_dialog.dart';

class Validator {
  static bool isValidatedPickedRangeDate(List<DateTime?> pickedValue) {
    if (pickedValue.length < 2 ||
        pickedValue[0] == null ||
        pickedValue[1] == null) {
      showErrorDialog(
        Get.context!,
        "Please select both Check-in and Check-out dates.",
      );
      return false;
    }
    if (pickedValue[0]!.isAtSameMomentAs(pickedValue[1]!)) {
      showErrorDialog(
        Get.context!,
        "Invalid Date: Check-in date cannot be the same as Check-out date.",
      );
      return false;
    }

    if (pickedValue[0]!.isAfter(pickedValue[1]!)) {
      showErrorDialog(
        Get.context!,
        "Invalid Date: Check-in date cannot be after Check-out date.",
      );
      false;
    }
    return true;
  }

  static String? username(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Username is required";
    }
    if (value.trim().length < 3) {
      return "Username must be at least 3 characters";
    }
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Email is required";
    }

    // Simple email regex
    final emailRegex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');

    if (!emailRegex.hasMatch(value.trim())) {
      return "Enter a valid email";
    }

    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return "Password is required";
    }

    if (value.length < 6) {
      return "Password must be at least 6 characters";
    }

    return null;
  }
}

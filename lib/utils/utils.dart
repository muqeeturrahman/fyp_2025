import 'package:flutter/material.dart';
import 'package:Fate/res/colors/app_colors.dart';
// import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class Utils {
  static void fieldFocusChange(
      BuildContext context, FocusNode current, FocusNode nextFocus) {
    current.unfocus();
    FocusScope.of(context).requestFocus(nextFocus);
  }

  // static toastMessageBottom(String message) {
  //   Fluttertoast.showToast(
  //     msg: message,
  //     backgroundColor: AppColors.blackColor,
  //     gravity: ToastGravity.BOTTOM,
  //   );
  // }

  // static toastMessageCenter(String message) {
  //   Fluttertoast.showToast(
  //     msg: message,
  //     backgroundColor: AppColors.blackColor,
  //     gravity: ToastGravity.CENTER,
  //   );
  // }

  static String dateFormateDayHoursMinutesMeridiem(String value) {
    DateTime date =
        DateTime.parse(value).toLocal(); // Convert to local time if needed

    String dayName =
        DateFormat('EEEE').format(date); // Day of the week (e.g., Friday)
    String formattedTime =
        DateFormat('hh:mm a').format(date); // 12-hour format with AM/PM

    // String result = "$dayName $formattedTime";
    String result = date.day == DateTime.now().day
        ? "Today $formattedTime"
        : "$dayName $formattedTime";
    return result;
  }

  static snackBar(String title, String message, {int? durationsInSeconds}) {
    Get.snackbar(title, message,
        colorText: AppColors.whiteColor,
        duration: Duration(seconds: durationsInSeconds ?? 3));
  }

  static bool isValidPassword(String password) {
    final passwordRegExp =
        RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@#$%^&+=!?*_-]).{8,}$');
    return passwordRegExp.hasMatch(password);
  }

  // RegExp for validating URLs
  static bool validateUrl(String url) {
    final RegExp urlRegExp = RegExp(
      r'^(https?|ftp):\/\/[^\s/$.?#].[^\s]*$',
      caseSensitive: false,
    );
    return urlRegExp.hasMatch(url);
  }

  // Method to show time picker and handle the result
  static Future<void> selectTime(
    BuildContext context,
    TextEditingController controller, {
    TimePickerEntryMode? initialEntryMode,
    required bool previousTimeValidation,
  }) async {
    final TimeOfDay? picked =
        await _showTimePicker(context, initialEntryMode: initialEntryMode);
    if (picked != null) {
      if (previousTimeValidation) {
        final now = TimeOfDay.now();
        final pickedTime = DateTime(
          DateTime.now().year,
          DateTime.now().month,
          DateTime.now().day,
          picked.hour,
          picked.minute,
        );
        final currentTime = DateTime(
          DateTime.now().year,
          DateTime.now().month,
          DateTime.now().day,
          now.hour,
          now.minute,
        );
        if (pickedTime.isBefore(currentTime)) {
          Utils.snackBar("Time", "Please select a future time.");
        } else {
          // ignore: use_build_context_synchronously
          _updateControllerText(context, controller, picked);
        }
      } else {
        // ignore: use_build_context_synchronously
        _updateControllerText(context, controller, picked);
      }
    }
  }

  // Method to handle the time picker dialog
  static Future<TimeOfDay?> _showTimePicker(BuildContext context,
      {TimePickerEntryMode? initialEntryMode}) async {
    DateTime now = roundToNextHalfHour(DateTime.now().toUtc()).toLocal();
    return await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(
        DateTime(now.year, now.minute, now.day, now.hour, now.minute),
      ),
      initialEntryMode: initialEntryMode ?? TimePickerEntryMode.dial,
    );
  }

  // Method to update the text controller
  static void _updateControllerText(BuildContext context,
      TextEditingController controller, TimeOfDay picked) {
    controller.text = picked.format(context);
  }

  static Future<void> selectDate(
      BuildContext context, TextEditingController controller) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      controller.text = DateFormat('yyyy-MM-dd').format(picked);
    }
  }

  static String dateFormateDMMMMYYYY(String value) {
    DateTime date = DateTime.parse(value).toLocal();
    String formattedDate = DateFormat('d MMMM, yyyy').format(date);
    return formattedDate;
  }

  static String toTwoDigit(int number) {
    return number.toString().padLeft(2, '0');
  }

  static DateTime roundToNextHalfHour(DateTime dateTime) {
    int minute = dateTime.minute;
    int hour = dateTime.hour;

    if (minute > 0 && minute < 30) {
      // Round to the next half-hour mark (30 mins).
      return DateTime.parse(
          '${toTwoDigit(dateTime.year)}-${toTwoDigit(dateTime.month)}-${toTwoDigit(dateTime.day)} ${toTwoDigit(dateTime.hour)}:30:00.000Z');
    } else if (minute > 30 && minute < 60) {
      // Round to the next hour on the half-hour mark.
      return DateTime.parse(
          '${toTwoDigit(dateTime.year)}-${toTwoDigit(dateTime.month)}-${toTwoDigit(dateTime.day)} ${toTwoDigit(hour + 1)}:00:00.000Z');
    } else {
      // Round to the top of the next hour.
      return dateTime;
    }
  }
}

import 'package:Fate/data/repository/booking_repository/booking_repository.dart';
import 'package:Fate/res/components/your_booking_cancelled_dialog.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class VendorBookingController extends GetxController {
  final bookRepo = BookingRepository();
  UserPreferences userPreferences = UserPreferences();

  final startTimeController = TextEditingController().obs;
  final dateController = TextEditingController().obs;
  final endTimeController = TextEditingController().obs;
  final activityController = TextEditingController().obs;
  final descriptionController = TextEditingController();

  RxBool loading = false.obs;
  RxBool ongoingLoader = true.obs;
  RxBool cancelledBookingLoader = true.obs;
  RxBool completedBookingLoader = true.obs;
  RxBool cancelLoader = false.obs;
  RxInt rating = 0.obs;
  RxInt ambiance = 0.obs;
  RxList ongoingBooking = [].obs;
  RxList cancelledBooking = [].obs;
  RxList completedBooking = [].obs;
  RxInt vendorStartindex = 0.obs;

  final List<String> reasons = [
    'Changed my mind',
    'Found a better option',
    'Venue or location issue',
    'Personal reasons',
    'Weather concerns',
    'Health reasons',
    'Inconvenient time',
    'Other'
  ];

  void setRating(int value) {
    rating.value = value;
  }

  void setAmbiance(int value) {
    ambiance.value = value;
  }

  String formatTime(DateTime time) {
    DateFormat formatter = DateFormat('hh:mm a');
    return formatter.format(time);
  }

  String formatDate(String date) {
    DateTime dateTime = DateTime.parse(date);
    return DateFormat('yyyy-MM-dd').format(dateTime);
  }

  String convertUtcDateIntoTime(String date) {
    DateTime localDateTime = DateTime.parse(date).toLocal();
    String formattedTime = DateFormat('hh:mm a').format(localDateTime);
    return formattedTime;
  }

  void clearReasonTextfied() {
    activityController.value.clear();
    descriptionController.clear();
  }

  String getPageNameFromTabIndex(int index) {
    if (index == 0) {
      return "ongoing";
    } else if (index == 1) {
      return "cancelled";
    } else {
      return "completed";
    }
  }

  void getbookingServices({required String tapStatus, isLoading = false}) {
    if (isLoading) {
      if (tapStatus == "ongoing") {
        ongoingLoader.value = true;
      } else if (tapStatus == "cancelled") {
        cancelledBookingLoader.value = true;
      } else {
        completedBookingLoader.value = true;
      }
    }
    userPreferences.getUserToken().then((token) {
      bookRepo.getMyBooking(token.toString(), tapStatus).then((value) {
        if (value["status"] == true) {
          if (tapStatus == "ongoing") {
            ongoingBooking.clear();
            ongoingBooking.addAll(value["data"]);
            ongoingLoader.value = false;
          } else if (tapStatus == "cancelled") {
            cancelledBooking.clear();
            cancelledBooking.addAll(value["data"]);
            cancelledBookingLoader.value = false;
          } else if (tapStatus == "completed") {
            completedBooking.clear();
            completedBooking.addAll(value["data"]);
            completedBookingLoader.value = false;
          }
        } else {
          Utils.snackBar("Event", value["message"].toString());
        }
      }).onError((error, stackTrace) {
        tapStatus == "ongoing"
            ? ongoingLoader.value = false
            : tapStatus == "cancelled"
                ? cancelledBookingLoader.value = false
                : completedBookingLoader.value = false;
        Utils.snackBar("Error", error.toString());
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      tapStatus == "ongoing"
          ? ongoingLoader.value = false
          : tapStatus == "cancelled"
              ? cancelledBookingLoader.value = false
              : completedBookingLoader.value = false;
      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }

  void cancelBookingServices(context, {bookingID}) {
    cancelLoader.value = true;
    Map data = {
      'bookingId': bookingID,
      'reason': activityController.value.text.toString(),
      'description': descriptionController.text.toString(),
    };

    userPreferences.getUserToken().then((token) {
      bookRepo.cancelBooking(token.toString(), data).then((value) {
        cancelLoader.value = false;
        if (value["status"] == true) {
          showDialog(
              barrierColor: Colors.black,
              context: context,
              builder: (BuildContext context) {
                return YourBookingCancelled(
                  text1: 'Booking Cancelled ',
                  text2: 'Your booking has been cancelled',
                  textbutton: 'Continue',
                  onpress: () {
                    clearReasonTextfied();
                    Get.close(3);
                    vendorStartindex.value = 1;
                    cancelledBookingLoader.value = true;
                    getbookingServices(tapStatus: "cancelled");
                  },
                );
              });
        } else {
          Utils.snackBar('Book', value["message"]);
        }
      }).onError((error, stackTrace) {
        cancelLoader.value = false;
        Utils.snackBar("Error", error.toString());
      });
    }).onError((error, stackTrace) {
      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }
}

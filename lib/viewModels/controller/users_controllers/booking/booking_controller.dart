import 'package:Fate/data/repository/booking_repository/booking_repository.dart';
import 'package:Fate/res/components/custom_dialog_book.dart';
import 'package:Fate/res/components/your_booking_cancelled_dialog.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class BookingController extends GetxController {
  final bookRepo = BookingRepository();
  UserPreferences userPreferences = UserPreferences();
  var bookingId = "";

  final startTimeController = TextEditingController().obs;
  final dateController = TextEditingController().obs;
  final endTimeController = TextEditingController().obs;
  RxBool isFrom = true.obs;
  RxBool loading = false.obs;
  RxBool ongoingLoader = true.obs;
  RxBool cancelledBookingLoader = true.obs;
  RxBool completedBookingLoader = true.obs;
  RxList ongoingBooking = [].obs;
  RxList cancelledBooking = [].obs;
  RxList completedBooking = [].obs;
  RxInt userStartindex = 0.obs;
  final activityController = TextEditingController().obs;
  final descriptionController = TextEditingController();
  RxBool cancelLoader = false.obs;
  RxInt rating = 0.obs;
  RxInt ambiance = 0.obs;
  final reviewController = TextEditingController();
  RxBool reviewLoading = false.obs;

  final reasons = [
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

  setBookingID(id, serviceSTime, serviceETime) {
    Logger.logInfo(serviceSTime, name: "booking");
    DateTime startTime =
        Utils.roundToNextHalfHour(DateTime.parse(serviceSTime));
    startTimeController.value.text =
        convertUtcDateIntoTime(startTime.toString());
    Logger.logInfo(startTimeController.value.text, name: "booking");
    DateTime endTime = Utils.roundToNextHalfHour(DateTime.parse(serviceETime));
    Logger.logInfo(endTime.toString(), name: "booking");
    bookingId = id;
    if (endTime.difference(startTime).inMinutes > 30) {
      endTimeController.value.text = convertUtcDateIntoTime(
          startTime.add(Duration(minutes: 30)).toString());
    } else {
      endTimeController.value.text = convertUtcDateIntoTime(endTime.toString());
    }
  }

  void clearReasonTextfied() {
    activityController.value.clear();
    descriptionController.clear();
  }

  void updateFavState(index) {
    ongoingBooking[index]["isFavourite"] =
        !ongoingBooking[index]["isFavourite"];
    update();
  }

  void selectYourTime(
      {required String formattedTime, required bool isStartTime}) {
    if (isStartTime) {
      startTimeController.value = TextEditingController(text: formattedTime);
    } else {
      endTimeController.value = TextEditingController(text: formattedTime);
    }
    Get.appUpdate();
  }

  String convertUtcDateIntoTime(String date) {
    DateTime localDateTime = DateTime.parse(date).toLocal();
    String formattedTime = DateFormat('hh:mm a').format(localDateTime);
    return formattedTime;
  }

  String convertTimeIntoUtcDatetoString(String time, String date) {
    DateFormat dateFormat = DateFormat('yyyy-MM-dd hh:mm a');
    String currentDate = DateFormat('yyyy-MM-dd').format(DateTime.parse(date));
    String dateTimeString = "$currentDate $time";
    DateTime localDateTime = dateFormat.parse(dateTimeString);
    return localDateTime.toUtc().toString();
  }

  DateTime convertTimeIntoUtcDate(String time) {
    DateFormat dateFormat = DateFormat('yyyy-MM-dd hh:mm a');
    String currentDate = DateFormat('yyyy-MM-dd').format(DateTime.now());
    String dateTimeString = "$currentDate $time";
    DateTime localDateTime = dateFormat.parse(dateTimeString);
    return localDateTime.toUtc();
  }

  DateTime combineTimeIntoGivenDate(String time, String date) {
    // do it tomorrow
    DateFormat dateFormat = DateFormat('yyyy-MM-dd hh:mm a');
    String currentDate = DateFormat('yyyy-MM-dd').format(DateTime.parse(date));
    String dateTimeString = "$currentDate $time";
    DateTime localDateTime = dateFormat.parse(dateTimeString);
    return localDateTime.toLocal();
  } // end

  bool checkIfServiceTimePassed(String serviceEndTime) {
    DateTime currentDateTime = DateTime.now();

    DateTime selectedStartDateTime = combineTimeIntoGivenDate(
            startTimeController.value.text.toString(),
            dateController.value.text)
        .toLocal();
    DateTime selectedEndDateTime = combineTimeIntoGivenDate(
            endTimeController.value.text.toString(), dateController.value.text)
        .toLocal();

    // DateTime serviceEndDateTime = DateTime.parse(
    //         "${currentDateTime.toString().split(" ")[0]} ${serviceEndTime.toString().split(" ")[1]}")
    //     .toLocal();

    // DateTime startDateTime = DateTime.parse(serviceStartTime).toLocal();
    // DateTime endDateTime = DateTime.parse(
    //         "${currentDateTime.toString().split(" ")[0]} ${serviceEndTime.toString().split("")[1]}")
    //     .toLocal();
    // DateTime currentSelectedDateTime = DateTime.parse(
    //     "${dateController.value.text.toString().split(" ")[0]} ${currentDateTime.toString().split("")[1]}");

    /**
     * current time phalay h selected time se OR same moment h tw (true)
     * current time phalay h selected end time se
     */
    if ((currentDateTime.isBefore(selectedStartDateTime) ||
            currentDateTime.isAtSameMomentAs(selectedStartDateTime)) &&
        (currentDateTime.isBefore(selectedEndDateTime) ||
            currentDateTime.isAtSameMomentAs(selectedEndDateTime))) {
      return true;
    } else {
      return false;
    }
  }

  bool checkIfSelectedTimeInBetweenServiveTime(
      String serviceStartTime, String serviceEndTime) {
    DateTime startTime =
        convertTimeIntoUtcDate(startTimeController.value.text.toString())
            .toLocal();
    DateTime endTime =
        convertTimeIntoUtcDate(endTimeController.value.text.toString())
            .toLocal();
    String serviceStartDateTime =
        "${startTime.toString().split(" ")[0]} ${serviceStartTime.toString().split(" ")[1]}";
    String serviceEndDateTime =
        "${endTime.toString().split(" ")[0]} ${serviceEndTime.toString().split(" ")[1]}";

    DateTime sst = DateTime.parse(serviceStartDateTime).toLocal();
    DateTime set = DateTime.parse(serviceEndDateTime).toLocal();
    bool isWithinServiceTime =
        (startTime.isAfter(sst) || startTime.isAtSameMomentAs(sst)) &&
            (endTime.isBefore(set) || endTime.isAtSameMomentAs(set));
    return isWithinServiceTime;
  }

  void onSubmit(eventStartingDate, eventEndingDate, context) {
    if (dateController.value.text != "") {
      if (startTimeController.value.text != "" &&
          endTimeController.value.text != "") {
        bookServices(context);
        // if (checkIfSelectedTimeInBetweenServiveTime(
        //     eventStartingDate, eventEndingDate)) {
        //   if (checkIfServiceTimePassed(eventEndingDate)) {
        //     bookServices(context);
        //   } else {
        //     Utils.snackBar(
        //         "Booking", "Cannot proceed The service time is already over.");
        //   }
        // }
        // else {
        //   Utils.snackBar("Booking", "Time is outside the service time range.");
        // }
      } else {
        Utils.snackBar("Booking", "Please Set start Time and end Time");
      }
    } else {
      Utils.snackBar("Booking", "Please Select Date.");
    }
  }

  void bookServices(context) {
    loading.value = true;
    Map data = {
      'date': dateController.value.text.toString(),
      'startTime': convertTimeIntoUtcDatetoString(
          startTimeController.value.text.toString(),
          dateController.value.text.toString()),
      'endTime': convertTimeIntoUtcDatetoString(
          endTimeController.value.text.toString(),
          dateController.value.text.toString()),
      'serviceId': bookingId,
    };

    userPreferences.getUserToken().then((token) {
      bookRepo.bookService(token.toString(), data).then((value) {
        loading.value = false;
        if (value["status"] == true) {
          showDialog(
              barrierColor: Colors.black.withOpacity(0.9),
              context: context,
              builder: (BuildContext context) {
                return const CustomDialog();
              });
        } else {
          Utils.snackBar('Book', value["message"]);
        }
      }).onError((error, stackTrace) {
        reviewLoading.value = false;
        Utils.snackBar("Error", error.toString());
      });
    }).onError((error, stackTrace) {
      reviewLoading.value = false;
      Utils.snackBar("Error", error.toString());
      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }

  void getbookingServices({required String tapStatus}) {
    // tapStatus == "ongoing"
    //     ? ongoingLoader.value = true
    //     : tapStatus == "cancelled"
    //         ? cancelledBookingLoader.value = true
    //         : completedBookingLoader.value = true;
    userPreferences.getUserToken().then((token) {
      bookRepo.getMyBooking(token.toString(), tapStatus).then((value) {
        if (value["status"] == true) {
          if (tapStatus == "ongoing") {
            ongoingBooking.clear();
            ongoingBooking.addAll(value["data"]);
            ongoingLoader.value = false;
          } else if (tapStatus == "cancelled") {
            cancelledBookingLoader.value = true;
            cancelledBooking.clear();
            cancelledBooking.addAll(value["data"]);
            cancelledBookingLoader.value = false;
          } else if (tapStatus == "completed") {
            completedBookingLoader.value = true;
            completedBooking.clear();
            completedBooking.addAll(value["data"]);
            completedBookingLoader.value = false;
          }
        } else {
          Utils.snackBar("Event", value["message"].toString());
          tapStatus == "ongoing"
              ? ongoingLoader.value = false
              : tapStatus == "cancelled"
                  ? cancelledBookingLoader.value = false
                  : completedBookingLoader.value = false;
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
                    Get.close(4);
                    userStartindex.value = 1;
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

  void ratingCompletedServices(context, {id}) {
    reviewLoading.value = true;
    Map data = {
      "rating": rating.value,
      "ambiance": ambiance.value,
      "review": reviewController.text.toString(),
      'sourceId': id,
    };

    userPreferences.getUserToken().then((token) {
      bookRepo.ratingServices(token.toString(), data).then((value) {
        reviewLoading.value = false;
        if (value["status"] == true) {
          Utils.snackBar("Alert", value["message"]);
          Get.close(1);
        } else {
          Utils.snackBar('Book', value["message"]);
        }
      }).onError((error, stackTrace) {
        reviewLoading.value = false;
        Utils.snackBar("Error", error.toString());
      });
    }).onError((error, stackTrace) {
      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }
}

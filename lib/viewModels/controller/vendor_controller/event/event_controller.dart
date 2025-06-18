import 'package:Fate/data/repository/event_repository/event_repository.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/view/navbar/nav.dart';
import 'package:Fate/viewModels/controller/nav/nav_controller.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class EventController extends GetxController {
  final eventRepo = EventRepository();
  UserPreferences userPreferences = UserPreferences();
  final navController = Get.put(NavController());

  final resonController = TextEditingController().obs;
  final descriptionController = TextEditingController().obs;
  final reson = [
    "Violation of Terms of Service",
    "Harassment or Bullying",
    "Inappropriate Content",
    "Fraud or Scamming",
    "Spam or Phishing",
    "Hate Speech or Discrimination",
    "Illegal Activities"
  ];

  RxBool allEventLoading = true.obs;
  RxBool myEventLoading = true.obs;
  RxBool completedEventLoading = true.obs;

  RxBool deleteLoading = false.obs;
  RxBool reportLoading = false.obs;
  RxList myEvents = [].obs;
  RxList allEvents = [].obs;
  RxList completed = [].obs;
  RxDouble angle = 1.57.obs;

  RxInt userStartindex = 0.obs;
  RxInt vendorStartindex = 0.obs;

  void rotateImage() {
    angle.value = (angle.value == 0.0) ? 3.14 / 2 : 0;
  }

  Future<void> launch(url) async {
    if (!await launchUrl(Uri.parse(url))) {
      throw Exception('Could not launch $url');
    }
  }

  void getEvents({required String tapStatus, isLoading = false}) {
    if (isLoading) {
      if (tapStatus == "myEvents") {
        myEventLoading.value = true;
      } else if (tapStatus == "allEvents" || tapStatus == "othersEvents") {
        allEventLoading.value = true;
      } else {
        completedEventLoading.value = true;
      }
    }
    userPreferences.getUserToken().then((token) {
      eventRepo.getMyEvent(token.toString(), tapStatus).then((value) {
        if (value["status"] == true) {
          if (tapStatus == "myEvents") {
            myEvents.clear();
            myEvents.addAll(value["data"]);
            myEventLoading.value = false;
          } else if (tapStatus == "allEvents" || tapStatus == "othersEvents") {
            allEvents.clear();
            allEvents.addAll(value["data"]);
            allEventLoading.value = false;
          } else if (tapStatus == "completed") {
            completed.clear();
            completed.addAll(value["data"]);
            completedEventLoading.value = false;
          }
        } else {
          Utils.snackBar("Event", value["message"].toString());
        }
      }).onError((error, stackTrace) {
        tapStatus == "myEvents"
            ? myEventLoading.value = false
            : tapStatus == "allEvents"
                ? allEventLoading.value = false
                : completedEventLoading.value = false;
        Utils.snackBar("Error", error.toString());
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      tapStatus == "myEvents"
          ? myEventLoading.value = false
          : tapStatus == "allEvents"
              ? allEventLoading.value = false
              : completedEventLoading.value = false;
      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }

  void deleteEvent(String eventId) {
    deleteLoading.value = true;
    Map data = {
      "id": eventId,
    };
    userPreferences.getUserToken().then((token) {
      eventRepo.deleteMyEvent(token.toString(), data).then((value) {
        deleteLoading.value = false;
        value;
        if (value["status"] == true) {
          removeEvent(eventId.toString());
          Get.close(2);
          Utils.snackBar("Event", value["message"].toString());
        } else {
          Utils.snackBar("Event", value["message"].toString());
        }
      }).onError((error, stackTrace) {
        deleteLoading.value = false;
        Utils.snackBar("Error", error.toString());
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      deleteLoading.value = false;
      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }

  void reportEvent(String eventId) {
    reportLoading.value = true;
    Map data = {
      'reportedId': eventId,
      'reason': resonController.value.text,
      'text': descriptionController.value.text,
      'type': "event",
    };

    userPreferences.getUserToken().then((token) {
      eventRepo.reportEvent(token.toString(), data).then((value) {
        reportLoading.value = false;
        if (value["status"] == true) {
          descriptionController.value.clear();
          userStartindex.value = 0;
          vendorStartindex.value = 0;
          Get.offUntil(
            GetPageRoute(
              page: () {
                navController.onItemTaapped(3);
                return const Nav();
              },
            ),
            (route) => route.settings.name == "/Nav",
          );
          Utils.snackBar('Report', value["message"]);
        } else {
          descriptionController.value.clear();
          reportLoading.value = false;
          Utils.snackBar('Report', value["message"]);
        }
      }).onError((error, stackTrace) {
        reportLoading.value = false;
        Utils.snackBar("Error", error.toString());
      });
    }).onError((error, stackTrace) {
      reportLoading.value = false;
      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }

  void addEvent(dynamic data) {
    myEvents.add(data);
  }

  void removeEvent(String eventId) {
    myEvents.removeWhere((element) => element["_id"] == eventId);
  }

  void removeAndUpdateEvent(String eventId, data) {
    int index = myEvents.indexWhere((element) => element["_id"] == eventId);
    myEvents.removeAt(index);
    myEvents.insert(index, data);
  }
}

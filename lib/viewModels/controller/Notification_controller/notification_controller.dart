import 'package:Fate/data/repository/notification_repository/notification_repository.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:Fate/viewModels/services/session_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationController extends GetxController {
  RxList notificationList = [].obs;
  RxBool notificationLoader = false.obs;
  RxInt notifcationCount = 0.obs;
  final notifcatioRepo = NotificationRepository();
  UserPreferences userPreferences = UserPreferences();
  final TextEditingController sessionCodeController = TextEditingController();

  removeNotificationIndex(index) {
    notificationList.removeAt(index);
  }

  changeValue(int count) {
    notifcationCount.value = count;
  }

  void extractCode(String value) {
    String sentence = value;

    // Use a regular expression to extract the numeric code
    RegExp regExp = RegExp(r'\d{6}');
    String? code = regExp.firstMatch(sentence)?.group(0);

    debugPrint(code); // Output: 292178
    sessionCodeController.text = code ?? "";
    SessionService.setSessionCode(sessionCodeController.text);
  }

  void getNotification() {
    notificationLoader.value = true;
    userPreferences.getUserToken().then((token) {
      notifcatioRepo.getNotication(token.toString()).then((value) {
        if (value["status"] == true) {
          notificationList.clear();
          notificationList.value = value["data"];
        } else {
          notificationList.clear();
          notificationLoader.value = false;
          Utils.snackBar("Notification", value["message"].toString());
        }
        notificationLoader.value = false;
      }).onError((error, stackTrace) {
        notificationLoader.value = false;

        Utils.snackBar("Error", error.toString());
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      notificationLoader.value = false;

      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }
}

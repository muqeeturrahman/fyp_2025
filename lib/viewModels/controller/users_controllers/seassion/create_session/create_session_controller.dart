import 'package:Fate/data/repository/session_repository/session_repository.dart';
import 'package:Fate/res/components/your_booking_cancelled_dialog.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/view/UserFolder/search_user/search_user_controller.dart';
import 'package:Fate/view/navbar/nav.dart';
import 'package:Fate/viewModels/controller/nav/nav_controller.dart';
import 'package:Fate/viewModels/controller/prefence_controller/prefence_controller.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateSessionController extends GetxController {
  final _sessionRepo = SessionRepository();
  var sessionNameController = TextEditingController().obs;
  UserPreferences userPreferences = UserPreferences();
  final navController = Get.put(NavController());

  RxString groupSizeSelectedTab = "".obs;
  RxString selectChooseTime = ''.obs;
  RxString selectLocation = ''.obs;
  RxInt sessionDistance = 0.obs;
  RxList selectVibeData = [].obs;
  RxList selectPreferencesData = [].obs;
  RxList invitedusers = [].obs;
  RxBool loading = false.obs;

  void setPreferenceData(dynamic preferenceData) {
    groupSizeSelectedTab.value = preferenceData["groupSize"];
    selectChooseTime.value = preferenceData["chooseTime"];
    selectLocation.value = preferenceData["location"];
    sessionDistance.value =
        double.parse(preferenceData["distance"].toString()).toInt();
    selectVibeData.addAll(preferenceData["vibes"]);
    selectPreferencesData.addAll(preferenceData["preferences"]);
  }

  void addInvitedusers(RxList users) {
    invitedusers.addAll(users);
  }

  void createSession(context, RxList inviteUsers) {
    loading.value = true;
    Map data = {
      "sessionName": sessionNameController.value.text,
      "moodLocation": selectLocation.value.toString().toLowerCase(),
      "groupSize": groupSizeSelectedTab.value.toString().toLowerCase(),
      "sessionDistance": sessionDistance.value,
      "sessionTime": selectChooseTime.toString().toLowerCase(),
      "sessionVibes": [],
      "sessionPreference": [],
      "invitedusers": []
    };

    for (var element in selectVibeData) {
      data["sessionVibes"].add(element.toString());
    }

    for (var element in selectPreferencesData) {
      data["sessionPreference"].add(element.toString());
    }

    for (var element in inviteUsers) {
      data["invitedusers"].add(element.toString());
    }

    userPreferences.getUserToken().then((token) {
      _sessionRepo.createSession(data, token.toString()).then((value) {
        loading.value = false;
        if (value["status"] == true) {
          Get.delete<PrefenceController>();
          Get.delete<CreateSessionController>();
          Get.delete<SearchUserController>();
          showDialog(
              barrierColor: Colors.black,
              context: context,
              builder: (BuildContext context) {
                return YourBookingCancelled(
                  text1: 'Session Created',
                  text2: 'Your session has been created',
                  textbutton: 'Continue',
                  onpress: () {
                    Get.offUntil(
                      GetPageRoute(
                        page: () {
                          navController.onItemTaapped(4);
                          return const Nav();
                        },
                      ),
                      (route) => route.settings.name == "/Nav",
                    );
                  },
                );
              });
          // setUser(SearchUser.fromJson(value["data"]));
        } else {
          Utils.snackBar('Session', value["message"].toString());
        }
        // Utils.snackBar('Mood', value["message"].toString());
      }).onError((error, stackTrace) {
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      loading.value = false;
      Utils.snackBar("Error", error.toString());
    });
  }
}

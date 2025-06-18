import 'package:Fate/data/repository/session_repository/session_repository.dart';
import 'package:Fate/utils/app_keys.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/view/UserFolder/sessionModule/friends_get_together_screen.dart';
import 'package:Fate/viewModels/controller/prefence_controller/prefence_controller.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:Fate/viewModels/controller/users_controllers/seassion/session_controller.dart';
import 'package:Fate/viewModels/services/session_service.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class JoinSessionController extends GetxController {
  final _sessionRepo = SessionRepository();
  UserPreferences userPreferences = UserPreferences();

  RxString groupSizeSelectedTab = "".obs;
  RxString selectChooseTime = ''.obs;
  RxString selectLocation = ''.obs;
  RxInt sessionDistance = 0.obs;
  RxList selectVibeData = [].obs;
  RxList selectPreferencesData = [].obs;
  RxList invitedusers = [].obs;
  RxBool loading = false.obs;

  void setPreferenceAndJoinSession(dynamic preferenceData) {
    groupSizeSelectedTab.value = preferenceData["groupSize"];
    selectChooseTime.value = preferenceData["chooseTime"];
    selectLocation.value = preferenceData["location"];
    sessionDistance.value =
        double.parse(preferenceData["distance"].toString()).toInt();
    selectVibeData.addAll(preferenceData["vibes"]);
    selectPreferencesData.addAll(preferenceData["preferences"]);
    joinSession();
  }

  void joinSession() async {
    loading.value = true;
    String code = await SessionService.getSessionCode();
    Map data = {
      "moodLocation": selectLocation.value.toString().toLowerCase(),
      "groupSize": groupSizeSelectedTab.value.toString().toLowerCase(),
      "sessionDistance": sessionDistance.value,
      "sessionTime": selectChooseTime.toString().toLowerCase(),
      "sessionVibes": [],
      "sessionPreference": [],
      "sessionCode": code.toString()
    };

    for (var element in selectVibeData) {
      data["sessionVibes"].add(element.toString());
    }

    for (var element in selectPreferencesData) {
      data["sessionPreference"].add(element.toString());
    }

    userPreferences.getUserToken().then((token) {
      _sessionRepo.joinSession(data, token.toString()).then((value) {
        loading.value = false;
        if (value["status"] == true) {
          Get.delete<PrefenceController>();
          Get.delete<JoinSessionController>();
          final sessionController = Get.put(SessionController());
          sessionController.setSessionId(value["data"]["session"]["_id"]);
          Get.off(() => FriendsGetTogetherScreen(
                page: AppKeys.joinSessionPage,
                sessionController: sessionController,
              ));

          // setUser(SearchUser.fromJson(value["data"]));
        } else {
          Get.delete<PrefenceController>();
          Get.delete<JoinSessionController>();
          Get.close(1);
          Utils.snackBar('Session', value["message"].toString());
        }
      }).onError((error, stackTrace) {
        Utils.snackBar('Error', error.toString());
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

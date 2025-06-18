import 'package:Fate/data/repository/auth_repository/auth_repository.dart';
import 'package:Fate/models/login/user_model.dart';
import 'package:Fate/utils/app_keys.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/res/components/input_dialog.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/view/navbar/nav.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:Fate/viewModels/controller/users_controllers/seassion/join_session/join_session_controller.dart';
import 'package:Fate/viewModels/controller/users_controllers/user_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PrefenceController extends GetxController {
  RxInt index = 0.obs;
  RxDouble distanceValue = 0.0.obs;
  Rx<TextEditingController> numberOfParticipant = TextEditingController().obs;
  final userController = Get.put(UserController());
  late final JoinSessionController joinSessionController;

  final _loginRepo = AuthRepository();

  UserPreferences userPreferences = UserPreferences();

  RxBool loading = false.obs;
  RxBool loadingVibesAndPre = false.obs;

  final List groupSizeData = [
    {'title': 'Single'},
    {'title': 'Couple'},
    {'title': 'Group'},
  ];

  RxString groupSizeSelectedTab = "".obs;

  final List chooseTime = [
    {'title': 'Morning'},
    {'title': 'Afternoon'},
    {'title': 'Night'},
  ];

  RxString selectChooseTime = ''.obs;

  final List chooseLocation = [
    {'title': 'Indoor'},
    {'title': 'Outdoor'},
  ];

  RxString selectLocation = ''.obs;

  // --------------------
  RxList vibedata = [].obs;

  RxList selectVibeData = [].obs;

  // ---------------------
  RxList preferencesData = [].obs;

  RxList selectPreferencesData = [].obs;

  dynamic getPreferencesData() {
    return {
      "groupSize": groupSizeSelectedTab.value,
      "chooseTime": selectChooseTime.value,
      "location": selectLocation.value,
      "vibes": selectVibeData,
      "preferences": selectPreferencesData,
      "distance": distanceValue.value
    };
  }

  void goToNextIndex() {
    index++;
  }

  void selectVibeToggle(int index) {
    if (selectVibeData.contains(vibedata[index]['_id'])) {
      selectVibeData.remove(vibedata[index]['_id']);
    } else {
      selectVibeData.add(vibedata[index]['_id']);
    }
  }

  void selectPreferenceToggle(int index) {
    if (selectPreferencesData.contains(preferencesData[index]['_id'])) {
      selectPreferencesData.remove(preferencesData[index]['_id']);
    } else {
      selectPreferencesData.add(preferencesData[index]['_id']);
    }
  }

  void initializeState(String fromKey) {
    // Initialize Vibes and Preferences data for all cases
    getVibesAndPreferences();

    if (fromKey == AppKeys.editVideKey) {
      Future.delayed(Duration.zero, () {
        setEditModePreferences();
      });
    } else if (fromKey == AppKeys.setMoodKey) {
      setMoodModePreferences();
    } else if (fromKey == AppKeys.joinSessionKey) {
      joinSessionController = Get.put(JoinSessionController());
    }
  }

  void setEditModePreferences() {
    final userMood = userController.user.value.user?.userMood;
    if (userMood != null) {
      groupSizeSelectedTab.value = userMood.groupSize.toString();
      selectChooseTime.value = userMood.moodTime.toString();
      selectLocation.value = userMood.moodLocation.toString();
      distanceValue.value =
          double.tryParse(userMood.moodDistance.toString()) ?? 0.0;
      numberOfParticipant.value.text = userMood.groupParticipantNo.toString();

      userMood.moodVibes?.forEach((element) {
        selectVibeData.add(element.sId);
      });

      userMood.moodPrefernces?.forEach((element) {
        selectPreferencesData.add(element.sId);
      });
    }
  }

  void setMoodModePreferences() {
    final userMood = userController.user.value.user?.userMood;
    if (userMood?.moodPrefernces != null) {
      for (var element in userMood!.moodPrefernces!) {
        selectPreferencesData.add(element.sId);
      }
      Logger.logInfo(selectPreferencesData.toString());
    }
  }

  bool goToSessionNextIndex(int tapIndex) {
    switch (tapIndex) {
      case 0:
        if (groupSizeSelectedTab.value == "" ||
            selectChooseTime.value == "" ||
            selectLocation.value == "" ||
            distanceValue.value == 0.0) {
          Utils.snackBar("Required", "Please fill all the tabs");
          return false;
        } else {
          index++;
          return false;
        }
      case 1:
        if (selectVibeData.isEmpty) {
          Utils.snackBar("Vibes", "Please select at least one of them");
          return false;
        } else {
          index++;
          return false;
        }
      case 2:
        if (selectPreferencesData.isEmpty) {
          Utils.snackBar("Preferences", "Please select at least one of them");
          return false;
        } else {
          return true;
        }
      default:
        return false;
    }
  }

  void goBackPreviousIndex() {
    index--;
  }

  void setGroupSizeData(int index, BuildContext context) {
    if (groupSizeData[index]['title'] == "Group") {
      final formKey = GlobalKey<FormState>();

      showDialog(
          barrierColor: Colors.black,
          context: context,
          builder: (BuildContext context) {
            return InputDialog(
              formKey: formKey,
              title: 'Group',
              subTitle: 'Please enter number of people',
              buttonTitle: "Continue",
              placeHolder: "Enter no of people",
              onSubmit: () {
                if (formKey.currentState!.validate()) {
                  groupSizeSelectedTab.value = groupSizeData[index]['title'];
                  Get.close(1);
                }
              },
              onClose: () {
                Get.close(1);
              },
              controller: numberOfParticipant.value,
            );
          });
    } else {
      groupSizeSelectedTab.value = groupSizeData[index]['title'];
    }
  }

  bool createServiceValidation() {
    if (selectVibeData.isEmpty) {
      Utils.snackBar("Required", "Please select your vibes");
      return false;
    } else if (groupSizeSelectedTab.value == "") {
      Utils.snackBar("Required", "Please select the participants");
      return false;
    } else if (selectChooseTime.value == "") {
      Utils.snackBar("Required", "Please select your time");

      return false;
    } else if (selectLocation.value == "") {
      Utils.snackBar("Required", "Please select your setting");

      return false;
    } else if (selectPreferencesData.isEmpty) {
      Utils.snackBar("Required", "Please select your preferences");

      return false;
    } else {
      return true;
    }
  }

  void setMood() {
    loading.value = true;
    Map data = {
      "groupSize": groupSizeSelectedTab.value.toString(),
      "moodDistance": distanceValue.value,
      "moodTime": selectChooseTime.value,
      "moodLocation": selectLocation.value,
      "moodVibes": [],
      "moodPrefernces": []
    };

    if (data["groupSize"] == "Group") {
      data["groupParticipantNo"] = numberOfParticipant.value.text;
    }

    for (var element in selectVibeData) {
      data["moodVibes"].add(element.toString());
    }

    for (var element in selectPreferencesData) {
      data["moodPrefernces"].add(element.toString());
    }

    userPreferences.getUserToken().then((token) {
      _loginRepo.setMood(data, token.toString()).then((value) {
        loading.value = false;
        if (value["status"] == true) {
          userController.setUser(UserModel.fromJson(value["data"]));
          Get.delete<PrefenceController>();
          Get.to(() => const Nav());
        }
        Utils.snackBar('Mood', value["message"].toString());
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

  void getVibesAndPreferences() {
    loadingVibesAndPre.value = true;
    userPreferences.getUserToken().then((token) {
      // Making both API calls in parallel

      Future.wait([
        _loginRepo.getVibes(token.toString()),
        _loginRepo.getPreferences(token.toString())
      ]).then((responses) {
        loadingVibesAndPre.value = false;
        var vibesResponse = responses[0];
        var preferencesResponse = responses[1];

        if (vibesResponse["status"] == true) {
          // Handle vibes response if needed
          vibedata.clear();
          vibedata.addAll(vibesResponse["data"]);
        } else {
          // Handle vibes error
          Utils.snackBar('Error', vibesResponse["message"].toString());
        }

        if (preferencesResponse["status"] == true) {
          preferencesData.clear();
          preferencesData.addAll(preferencesResponse["data"]);
        } else {
          // Handle preferences error
          Utils.snackBar('Error', preferencesResponse["message"].toString());
        }
      }).onError((error, stackTrace) {
        loadingVibesAndPre.value = false;
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
        Utils.snackBar("Error", error.toString());
      });
    }).onError((error, stackTrace) {
      loadingVibesAndPre.value = false;
      Utils.snackBar("Error", error.toString());
    });
  }
}

import 'package:Fate/data/repository/auth_repository/auth_repository.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/your_booking_cancelled_dialog.dart';
import 'package:Fate/utils/global.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/view/login/login_view.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingController extends GetxController {
  final _loginRepo = AuthRepository();
  final passwordController = TextEditingController().obs;
  final confirmPasswordController = TextEditingController().obs;

  final passwordNode = FocusNode();
  final confirmPasswordNode = FocusNode();

  RxBool showPassword = true.obs;
  RxBool showConfirmPassword = true.obs;
  RxBool notificationONOFFLoading = false.obs;
  UserPreferences userPreferences = UserPreferences();

  void toggleShowPassword() => showPassword.value = !showPassword.value;
  void toggleShowConfirmPassword() =>
      showConfirmPassword.value = !showConfirmPassword.value;

  RxBool loading = false.obs;

  void changePassword(context) {
    loading.value = true;
    Map data = {
      'password': passwordController.value.text,
    };

    userPreferences.getUserToken().then((token) {
      _loginRepo.changePassword(data, token.toString()).then((value) {
        loading.value = false;
        if (value["status"] == true) {
          userPreferences.saveUserToken(value["data"]["token"]).then((value) {
            showDialog(
                barrierColor: AppColors.blackColor,
                context: context,
                builder: (BuildContext context) {
                  return YourBookingCancelled(
                    text1: 'Password Changed',
                    text2: 'Your password has been changed',
                    textbutton: 'Go Back',
                    onpress: () {
                      Get.delete<SettingController>();
                      Get.close(2);
                    },
                  );
                });
          });
        }
        Utils.snackBar('Password', value["message"].toString());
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

  void toggleNotification() {
    notificationONOFFLoading.value = true;
    notificationONOFF.value = !notificationONOFF.value;
    Map data = {
      'isNotification': notificationONOFF.value,
    };
    userPreferences.getUserToken().then((token) {
      _loginRepo.toggleNotifiation(data, token.toString()).then((value) {
        notificationONOFFLoading.value = false;
        if (value["status"] == true) {
          notificationONOFF.value = value["data"]["isNotification"];
        } else {
          Utils.snackBar('Password', value["message"].toString());
        }
      }).onError((error, stackTrace) {
        if (kDebugMode) {
          Logger.logError(error.toString());
        }
      });
    }).onError((error, stackTrace) {
      notificationONOFFLoading.value = false;
      Utils.snackBar("Error", error.toString());
    });
  }

  void deleteAccount() {
    loading.value = true;

    userPreferences.getUserToken().then((token) {
      _loginRepo.deleteAccount(token.toString()).then((value) {
        if (value["status"] == true) {
          Utils.snackBar('Delete Account', value["message"].toString());
          userPreferences
              .removeUserToken()
              .then((value) => debugPrint(value.toString()));
          Get.offAll(() => const LoginScreen());
        } else {
          Utils.snackBar('Delete Account', value["message"].toString());
        }
        loading.value = false;
      }).onError((error, stackTrace) {
        loading.value = false;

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

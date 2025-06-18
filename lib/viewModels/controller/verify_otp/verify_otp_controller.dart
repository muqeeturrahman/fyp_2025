import 'dart:async';

import 'package:Fate/data/repository/auth_repository/auth_repository.dart';
import 'package:Fate/utils/global.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/view/create_profile/create_profile_user_screen.dart';
import 'package:Fate/view/create_profile/create_profile_vendor_screen.dart';
import 'package:Fate/view/reset_password/reset_password_screen.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VerifyOptController extends GetxController {
  final authRepo = AuthRepository();
  final userPreferences = UserPreferences();
  final countDownController = CountDownController();
  final pinController = TextEditingController().obs;

  RxString errorText = "* Required".obs;
  RxBool hasError = true.obs;
  RxBool isCountOver = true.obs;
  RxBool loading = false.obs;

  void verifyOPT(String from) {
    loading.value = true;
    Map data = {
      'otp': pinController.value.text,
    };

    if (from == "signup") {
      authRepo.verifyOptCode(data, localToken.value.toString()).then((value) {
        loading.value = false;
        if (value["status"] == true) {
          user = value["data"]["User"]["role"];

          Get.delete<VerifyOptController>();
          user == "user"
              ? Get.to(() => const CreateProfileUserScreen())
              : Get.to(() => const CreateProfileVendorScreen());
        }
        Utils.snackBar('Verify', value["message"]);
      }).onError((error, stackTrace) {
        loading.value = false;
        Utils.snackBar("Error", error.toString());
      });
    } else {
      authRepo.verifyForgotOtp(data, localToken.value.toString()).then((value) {
        loading.value = false;

        if (value["status"] == true) {
          Get.delete<VerifyOptController>();
          Get.to(() => const ResetPassword());
        }

        Utils.snackBar('Verify', value["message"]);
      }).onError((error, stackTrace) {
        loading.value = false;
        Utils.snackBar("Error", error.toString());
      });
    }
  }

  void resendOPT(String email) {
    // countDownController.restart();
    loading.value = true;
    Map data = {
      'email': email,
    };
    userPreferences.getUserToken().then((token) {
      authRepo.resendOptCode(data, token.toString()).then((value) {
        loading.value = false;
        if (value["status"] == true) {
          countDownController.start();
          user = value["data"]["role"];
        }
        Utils.snackBar('OTP', value["message"]);
      }).onError((error, stackTrace) {
        loading.value = false;
        Utils.snackBar("Error", error.toString());
      });
    }).onError((error, stackTrace) {
      loading.value = false;
      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }
}

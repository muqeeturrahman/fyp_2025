import 'dart:async';

import 'package:Fate/data/repository/auth_repository/auth_repository.dart';
import 'package:Fate/models/login/user_model.dart';
import 'package:Fate/models/login/vendor_model.dart';
import 'package:Fate/utils/global.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/view/create_profile/create_profile_user_screen.dart';
import 'package:Fate/view/create_profile/create_profile_vendor_screen.dart';
import 'package:Fate/view/login/login_view.dart';
import 'package:Fate/view/navbar/nav.dart';
import 'package:Fate/view/onboarding_screen.dart';
import 'package:Fate/view/verify_otp/verify_Otp_screen.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:Fate/viewModels/controller/users_controllers/user_controller.dart';
import 'package:Fate/viewModels/controller/users_controllers/vendor_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class SplashService {
  UserPreferences userPreferences = UserPreferences();
  final authRepo = AuthRepository();
  void isLogin() {
    userPreferences.getUserToken().then(
      (value) {
        if (value == "null" || value == "") {
          Timer(
            const Duration(seconds: 3),
            () {
              Get.to(() => const OnBoardingScreen());
            },
          );
        } else {
          Timer(const Duration(seconds: 2), () {
            authRepo.verifyToken(value.toString()).then((value) {
              if (value["status"] == true &&
                  value["data"]["User"]["role"] == "user") {
                final userController = Get.put(UserController());
                userController.setUser(UserModel.fromJson(value["data"]));
                user = value["data"]["User"]["role"];

                notificationONOFF.value =
                    value["data"]["User"]["isNotification"];

                Get.to(() => const Nav());
                Utils.snackBar('Profile', value["message"]);
              } else if (value["status"] == false &&
                  value["data"]["isVerified"] == false) {
                localToken.value = value["data"]["token"];
                user = value["data"]["role"];

                Get.to(() => VerifyOtpScreen(
                    screentype: "signup", userEmail: value["data"]["email"]));
                Utils.snackBar('Profile', value["message"]);
              } else if (value["status"] == false &&
                  value["data"]["isCompleted"] == false) {
                localToken.value = value["data"]["token"];
                user = value["data"]["role"];

                user == "user"
                    ? Get.to(() => const CreateProfileUserScreen())
                    : Get.to(() => const CreateProfileVendorScreen());

                Utils.snackBar('Profile', value["message"],
                    durationsInSeconds: 5);
              } else if (value["status"] == true &&
                  value["data"]["User"]["role"] == "organization") {
                // localToken.value = value["data"]["token"];
                final vendorController = Get.put(VendorController());
                vendorController.setVendor(VendorModel.fromJson(value["data"]));
                user = value["data"]["User"]["role"];
                notificationONOFF.value =
                    value["data"]["User"]["isNotification"];
                Get.to(() => const Nav());
                Utils.snackBar('Profile', value["message"]);
              } else {
                userPreferences.removeUserToken();
                Get.to(() => const LoginScreen());
              }
              // if (value["status"] == true) {
              //   user = value["data"]["User"]["role"];
              //   if (user == "user") {
              //     final userController = Get.put(UserController());
              //     userController.setUser(UserModel.fromJson(value["data"]));
              //     Get.to(() => const Nav());
              //   } else if (value["status"] == false &&
              //       value["data"]["isVerified"] == false) {
              //     user = value["data"]["role"];

              //     Get.to(() => VerifyOtpScreen(
              //         screentype: "signup",
              //         userEmail: value["data"]["email"]));
              //   } else if (value["status"] == false &&
              //       value["data"]["isCompleted"] == false) {
              //     user = value["data"]["role"];

              //     user == "user"
              //         ? Get.to(() => const CreateProfileUserScreen())
              //         : Get.to(() => const CreateProfileVendorScreen());
              //   } else {
              //     final vendorController = Get.put(VendorController());
              //     vendorController
              //         .setVendor(VendorModel.fromJson(value["data"]));
              //     Get.to(() => const Nav());
              //   }
              //   // Get.delete<EditVendorProfileController>();
              //   Utils.snackBar('Profile', value["message"]);
              // } else {
              //   Get.to(() => const LoginScreen());
              //   Utils.snackBar('Profile', value["message"]);
              // }
            }).onError((error, stackTrace) {
              Utils.snackBar("Error", error.toString());
            });
          });
        }
      },
    ).onError((error, stackTrace) {
      Timer(
        const Duration(seconds: 3),
        () {
          Get.to(() => const OnBoardingScreen());
        },
      );
      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }
}

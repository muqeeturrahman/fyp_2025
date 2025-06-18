import 'package:Fate/data/repository/auth_repository/auth_repository.dart';
import 'package:Fate/models/login/user_model.dart';
import 'package:Fate/models/login/vendor_model.dart';
import 'package:Fate/models/remember_me/remember_me_model.dart';
import 'package:Fate/utils/app_keys.dart';
import 'package:Fate/utils/global.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/view/authScreens/choose_your_group_screen.dart';
import 'package:Fate/view/create_profile/create_profile_user_screen.dart';
import 'package:Fate/view/create_profile/create_profile_vendor_screen.dart';
import 'package:Fate/view/verify_otp/verify_Otp_screen.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:Fate/viewModels/controller/users_controllers/user_controller.dart';
import 'package:Fate/viewModels/controller/users_controllers/vendor_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:Fate/view/navbar/nav.dart';

import 'package:get/get.dart';

class LoginController extends GetxController {
  final _loginRepo = AuthRepository();
  final emailController = TextEditingController().obs;
  final passwordController = TextEditingController().obs;

  final emailFocusNode = FocusNode().obs;
  final passwordFocusNode = FocusNode().obs;

  UserPreferences userPreferences = UserPreferences();
  final userController = Get.put(UserController());
  final vendorController = Get.put(VendorController());

  RxBool loading = false.obs;
  RxBool showPassword = true.obs;
  RxBool isRememberMe = false.obs;

  @override
  void onInit() {
    getRemeberMeData();
    super.onInit();
  }

  void getRemeberMeData() async {
    RememberMeModel data = await userPreferences.getRemberMe();
    emailController.value.text = data.email ?? "";
    passwordController.value.text = data.password ?? "";
    isRememberMe.value = data.remeber ?? false;
  }

  void rememberMe() {
    String email = emailController.value.text;
    String password = passwordController.value.text;
    if (email != "" && password != "") {
      userPreferences.remeberMe(emailController.value.text,
          passwordController.value.text, isRememberMe.value);
    }
  }

  void toggleShowPassword() => showPassword.value = !showPassword.value;

  void toggleIsRememberMe() {
    isRememberMe.value = !isRememberMe.value;
    isRememberMe.value ? rememberMe() : userPreferences.clearRemeberMe();
  }

  void clearFields() {
    emailController.value.clear();
    passwordController.value.clear();
  }

  void loginApi() {
    loading.value = true;
    Map data = {
      'email': emailController.value.text,
      'password': passwordController.value.text,
      "deviceToken": "abc"
    };

    _loginRepo.loginApi(data).then((value) {
      loading.value = false;

      if (value["status"] == true && value["data"]["User"]["role"] == "user") {
        userPreferences.saveUserToken(value["data"]["token"]).then((result) {
          userController.setUser(UserModel.fromJson(value["data"]));
          user = value["data"]["User"]["role"];
          notificationONOFF.value = value["data"]["User"]["isNotification"];
          userPreferences.saveUserId(value["data"]['User']["_id"]);
          clearFields();
          Get.delete<LoginController>();
          Get.to(() => const ChooseYourGroupScreen(
                from: AppKeys.setMoodKey,
              ));
        }).onError((error, stackTrace) {
          if (kDebugMode) {
            Logger.logError(error.toString());
          }
        });
      } else if (value["status"] == false &&
          value["data"]["isVerified"] == false) {
        localToken.value = value["data"]["token"];
        user = value["data"]["role"];
        clearFields();
        Get.delete<LoginController>();
        Get.to(() => VerifyOtpScreen(
            screentype: "signup", userEmail: emailController.value.text));
      } else if (value["status"] == false &&
          value["data"]["isCompleted"] == false) {
        localToken.value = value["data"]["token"];
        user = value["data"]["role"];
        Get.delete<LoginController>();
        clearFields();
        user == "user"
            ? Get.to(() => const CreateProfileUserScreen())
            : Get.to(() => const CreateProfileVendorScreen());
        Utils.snackBar('Profile', value["message"], durationsInSeconds: 4);
      } else if (value["status"] == true &&
          value["data"]["User"]["role"] == "organization") {
        userPreferences.saveUserToken(value["data"]["token"]).then((result) {
          vendorController.setVendor(VendorModel.fromJson(value["data"]));
          user = value["data"]["User"]["role"];
          notificationONOFF.value = value["data"]["User"]["isNotification"];

          clearFields();

          Get.delete<LoginController>();
          Get.to(() => const Nav());
        }).onError((error, stackTrace) {
          if (kDebugMode) {
            Logger.logError(error.toString());
          }
        });
      } else {
        Utils.snackBar('Login', value["message"].toString());
      }
    }).onError((error, stackTrace) {
      loading.value = false;
      print("$error Login Error");
      Utils.snackBar("Error", error.toString());
    });
  }
}

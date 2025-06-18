import 'package:Fate/data/repository/auth_repository/auth_repository.dart';
import 'package:Fate/utils/global.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/view/verify_otp/verify_Otp_screen.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignUpController extends GetxController {
  final authRepo = AuthRepository();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  var userType = "user"; // organization
  final emailFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();
  final confirmPasswordFocusNode = FocusNode();

  UserPreferences userPreferences = UserPreferences();

  RxBool loading = false.obs;

  RxBool showPassword = true.obs;
  RxBool showConfirmPassword = true.obs;
  RxBool isTermsSelected = false.obs;
  RxBool isUserSelected = true.obs;
  RxBool isVendorSelected = false.obs;

  void toggleShowPassword() => showPassword.value = !showPassword.value;
  void toggleShowConfirmPassword() =>
      showConfirmPassword.value = !showConfirmPassword.value;
  void toggleCheck() => isTermsSelected.value = !isTermsSelected.value;

  void toggleUserCheck(String type) {
    if (type == "user") {
      isUserSelected.value = true;
      isVendorSelected.value = false;
      userType = "user";
      user = "user"; // set into the global variable
    } else {
      isVendorSelected.value = true;
      isUserSelected.value = false;
      userType = "organization";
      user = "organization"; // set into the global variable
    }
  }

  void signupApi() {
    loading.value = true;
    Map data = {
      'email': emailController.text,
      'password': passwordController.text,
      'role': userType
    };

    authRepo.signupApi(data).then((value) {
      loading.value = false;
      if (value["status"] == true) {
        localToken.value = value["data"]["token"];
        Get.delete<SignUpController>();
        Get.to(() => VerifyOtpScreen(
            screentype: "signup", userEmail: emailController.text));
      }

      Utils.snackBar('SignUp', value["message"]);
      userPreferences.getUserToken();
    }).onError((error, stackTrace) {
      loading.value = false;
      Utils.snackBar("Error", error.toString());
    });
  }
}

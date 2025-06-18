import 'package:Fate/data/repository/auth_repository/auth_repository.dart';
import 'package:Fate/utils/global.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/view/verify_otp/verify_Otp_screen.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgotPasswordController extends GetxController {
  final _loginRepo = AuthRepository();
  final emailController = TextEditingController().obs;

  final emailFocusNode = FocusNode().obs;

  UserPreferences userPreferences = UserPreferences();

  RxBool loading = false.obs;

  void forgotPassword() {
    loading.value = true;
    Map data = {
      'email': emailController.value.text,
    };

    _loginRepo.forgotPassword(data).then((value) {
      loading.value = false;
      localToken.value = value["data"]["token"];
      if (value["status"] == true) {
        Get.delete<ForgotPasswordController>();
        Get.to(() => VerifyOtpScreen(
            screentype: 'Forgotpassword',
            userEmail: emailController.value.text));
      }

      Utils.snackBar('Forgot Password', value["message"].toString());
    }).onError((error, stackTrace) {
      loading.value = false;
      Utils.snackBar("Error", error.toString());
    });
  }
}

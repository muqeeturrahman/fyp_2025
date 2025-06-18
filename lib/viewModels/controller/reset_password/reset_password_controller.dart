import 'package:Fate/data/repository/auth_repository/auth_repository.dart';
import 'package:Fate/utils/global.dart';
import 'package:Fate/utils/logger.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/view/login/login_view.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ResetPasswordController extends GetxController {
  final _loginRepo = AuthRepository();
  final passwordController = TextEditingController().obs;
  final confirmPasswordController = TextEditingController().obs;

  final passwordNode = FocusNode();
  final confirmPasswordNode = FocusNode();

  RxBool showPassword = true.obs;
  RxBool showConfirmPassword = true.obs;
  UserPreferences userPreferences = UserPreferences();

  void toggleShowPassword() => showPassword.value = !showPassword.value;
  void toggleShowConfirmPassword() =>
      showConfirmPassword.value = !showConfirmPassword.value;

  RxBool loading = false.obs;

  void changePassword() {
    loading.value = true;
    Map data = {
      'password': passwordController.value.text,
    };

    _loginRepo.changePassword(data, localToken.value.toString()).then((value) {
      loading.value = false;
      if (value["status"] == true) {
        Get.delete<ResetPasswordController>();
        Get.to(() => const LoginScreen());
      }
      Utils.snackBar('Password', value["message"].toString());
    }).onError((error, stackTrace) {
      if (kDebugMode) {
        Logger.logError(error.toString());
      }
    });
  }
}

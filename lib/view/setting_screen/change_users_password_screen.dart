import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/app_input.dart';
import 'package:Fate/res/components/bdwidget2.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/viewModels/controller/setting/setting_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ChangeUsersPasswordScreen extends StatefulWidget {
  final SettingController settingController;
  const ChangeUsersPasswordScreen({super.key, required this.settingController});

  @override
  State<ChangeUsersPasswordScreen> createState() =>
      _ChangeUsersPasswordScreenState();
}

class _ChangeUsersPasswordScreenState extends State<ChangeUsersPasswordScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BgWidget2(
      children: SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.transparentcolor,
          appBar: AppBar(
            centerTitle: true,
            title: Text(
              'Change Password',
              style: urbanistFont(fontsize: 24, fontweight: FontWeight.w600),
            ),
            backgroundColor: AppColors.transparentcolor,
            leading: GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Image.asset(AssetsImages.backbutton),
            ),
          ),
          body: Container(
            margin: const EdgeInsets.symmetric(vertical: 20),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Obx(() {
                    return AppInput(
                      placeHolder: 'Enter your new password',
                      label: 'New Password',
                      obscureText: widget.settingController.showPassword.value,
                      onTap: widget.settingController.toggleShowPassword,
                      showPasswordIcon: true,
                      controller:
                          widget.settingController.passwordController.value,
                      errorLine: 2,
                      validator: (value) {
                        if (value == "") {
                          return "* Required";
                        } else if (value!.length < 8) {
                          return 'Password must contain at least 8 characters';
                        } else if (!Utils.isValidPassword(value)) {
                          return "Must include an uppercase, a lowercase letter, a number, and a special character (@#\$%^&+!=?*_-)";
                        } else {
                          return null;
                        }
                      },
                    );
                  }),
                  Obx(() {
                    return AppInput(
                      placeHolder: 'Re-enter your password',
                      label: 'Confirm Password',
                      obscureText:
                          widget.settingController.showConfirmPassword.value,
                      onTap: widget.settingController.toggleShowConfirmPassword,
                      showPasswordIcon: true,
                      controller: widget
                          .settingController.confirmPasswordController.value,
                      errorLine: 2,
                      validator: (value) {
                        if (value == "") {
                          return "* Required";
                        } else if (value!.length < 8) {
                          return 'Password must contain at least 8 characters';
                        } else if (!Utils.isValidPassword(value)) {
                          return "Must include an uppercase, a lowercase letter, a number, and a special character (@#\$%^&+!=?*_-)";
                        } else if (value !=
                            widget.settingController.passwordController.value
                                .text) {
                          return 'Password doesn\'t match';
                        } else {
                          return null;
                        }
                      },
                    );
                  }),
                  32.verticalSpace,
                  Obx(() {
                    return AppButton(
                      text: 'Change Password',
                      backgroundColor: Colors.amber,
                      buttonLoader: widget.settingController.loading.value,
                      onPress: () {
                        if (_formKey.currentState!.validate()) {
                          widget.settingController.confirmPasswordNode
                              .unfocus();

                          widget.settingController.changePassword(context);
                        }
                      },
                      textColor: AppColors.blackColor,
                    );
                  })
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

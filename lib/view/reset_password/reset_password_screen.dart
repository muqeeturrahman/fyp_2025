import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/app_input.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/view/login/login_view.dart';
import 'package:Fate/viewModels/controller/reset_password/reset_Password_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  final resetPasswordController = Get.put(ResetPasswordController());
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BgWidget(
      children: PopScope(
        onPopInvokedWithResult: (didPop, dynamic) {
          Get.offAll(() => const LoginScreen());
        },
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            leading: GestureDetector(
                onTap: () {
                  Get.offAll(() => const LoginScreen());
                },
                child: Image.asset('assets/backbutton.png')),
          ),
          body: Center(
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Text(
                      'Reset Password',
                      style: urbanistFont(
                          color: const Color(0xffFFFFFF),
                          fontsize: 30,
                          fontweight: FontWeight.w700),
                    ),
                    16.verticalSpace,
                    Text(
                      'Enter your new password',
                      style: urbanistFont(
                          color: const Color(0xffFFFFFF),
                          fontsize: 20,
                          fontweight: FontWeight.w500),
                      textAlign: TextAlign.center,
                    ),
                    20.verticalSpace,
                    Obx(() {
                      return AppInput(
                        controller:
                            resetPasswordController.passwordController.value,
                        focusNode: resetPasswordController.passwordNode,
                        placeHolder: 'Enter your new password',
                        label: 'New Password',
                        obscureText: resetPasswordController.showPassword.value,
                        onTap: resetPasswordController.toggleShowPassword,
                        showPasswordIcon: true,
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
                    15.verticalSpace,
                    Obx(() {
                      return AppInput(
                        controller: resetPasswordController
                            .confirmPasswordController.value,
                        focusNode: resetPasswordController.confirmPasswordNode,
                        placeHolder: 'Re-enter your password',
                        label: 'Confirm Password',
                        obscureText:
                            resetPasswordController.showConfirmPassword.value,
                        onTap:
                            resetPasswordController.toggleShowConfirmPassword,
                        showPasswordIcon: true,
                        errorLine: 2,
                        validator: (value) {
                          if (value == "") {
                            return "* Required";
                          } else if (value!.length < 8) {
                            return 'Password must contain at least 8 characters';
                          } else if (!Utils.isValidPassword(value)) {
                            return "Must include an uppercase, a lowercase letter, a number, and a special character (@#\$%^&+!=?*_-)";
                          } else if (value !=
                              resetPasswordController
                                  .passwordController.value.text) {
                            return 'Password doesn\'t match';
                          } else {
                            return null;
                          }
                        },
                      );
                    }),
                    11.verticalSpace,
                    Obx(() {
                      return !resetPasswordController.loading.value
                          ? AppButton(
                              text: "Reset",
                              backgroundColor: const Color(0xffFFCE00),
                              buttonLoader: false,
                              onPress: () {
                                if (_formKey.currentState!.validate()) {
                                  resetPasswordController.confirmPasswordNode
                                      .unfocus();

                                  resetPasswordController.changePassword();
                                }
                              },
                            )
                          : const Center(
                              child: CircularProgressIndicator(
                                color: AppColors.kPrimary,
                              ),
                            );
                    }),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

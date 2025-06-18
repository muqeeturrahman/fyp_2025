import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/app_input.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/utils/helper.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/viewModels/controller/signup/signup_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final signupController = Get.put(SignUpController());
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _formKey.currentState?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BgWidget(
      children: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          automaticallyImplyLeading: false,
        ),
        body: Center(
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Text(
                    'Sign Up',
                    style: urbanistFont(
                        color: const Color(0xffFFFFFF),
                        fontsize: 30,
                        fontweight: FontWeight.w700),
                  ),
                  10.verticalSpace,
                  Text(
                    'Create your account',
                    style: urbanistFont(
                        color: const Color(0xffFFFFFF),
                        fontsize: 18,
                        fontweight: FontWeight.w400),
                    textAlign: TextAlign.center,
                  ),
                  30.verticalSpace,
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 30.w),
                    child: Row(
                      children: [
                        Obx(() {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  signupController.toggleUserCheck("user");
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(2),
                                  decoration: BoxDecoration(
                                    border: Helper.border,
                                    color: AppColors.backgroundColor,
                                    borderRadius: BorderRadius.circular(100),
                                  ),
                                  child: CircleAvatar(
                                    radius: 6,
                                    backgroundColor:
                                        signupController.isUserSelected.value
                                            ? Colors.amber
                                            : Colors.transparent,
                                  ),
                                ),
                              ),
                              10.horizontalSpace,
                              Text(
                                'User',
                                style: urbanistFont(
                                    color: const Color(0XffFFFFFF),
                                    fontsize: 14,
                                    fontweight: FontWeight.w600),
                              ),
                            ],
                          );
                        }),
                        50.horizontalSpace,
                        Obx(() {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  signupController.toggleUserCheck("vendor");
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(2),
                                  decoration: BoxDecoration(
                                    border: Helper.border,
                                    color: AppColors.backgroundColor,
                                    borderRadius: BorderRadius.circular(100),
                                  ),
                                  child: CircleAvatar(
                                    radius: 6,
                                    backgroundColor:
                                        signupController.isVendorSelected.value
                                            ? Colors.amber
                                            : Colors.transparent,
                                  ),
                                ),
                              ),
                              10.horizontalSpace,
                              Text(
                                'Vendor',
                                style: urbanistFont(
                                    color: const Color(0XffFFFFFF),
                                    fontsize: 14,
                                    fontweight: FontWeight.w600),
                              ),
                            ],
                          );
                        }),
                      ],
                    ),
                  ),
                  24.verticalSpace,
                  AppInput(
                    validator: (value) {
                      if (value == "") {
                        return "* Required";
                      } else if (!value!.contains(RegExp(
                          r'^[a-zA-Z0-9]+([._%#+-]?[a-zA-Z0-9]+)*@[a-zA-Z0-9-]+\.[a-zA-Z]{2,}$'))) {
                        return "Please enter a valid email";
                      } else {
                        return null;
                      }
                    },
                    controller: signupController.emailController,
                    onEnventSumbit: (value) {
                      signupController.passwordFocusNode.requestFocus();
                    },
                    focusNode: signupController.emailFocusNode,
                    placeHolder: 'Enter your email address',
                    label: 'Email',
                    postfixIcon: Image.asset('assets/sms.png'),
                    showPasswordIcon: false,
                  ),
                  Obx(() {
                    return AppInput(
                      validator: (value) {
                        if (value == "") {
                          return "* Required";
                        } else if (value!.length < 8) {
                          return 'Password must contain at least 8 characters';
                        } else if (!Utils.isValidPassword(value)) {
                          return "Must include an uppercase, lowercase, number, and special character (@#\$%^&+!=?*_-)";
                        } else {
                          return null;
                        }
                      },
                      focusNode: signupController.passwordFocusNode,
                      onEnventSumbit: (value) {
                        signupController.confirmPasswordFocusNode
                            .requestFocus();
                      },
                      errorLine: 2,
                      controller: signupController.passwordController,
                      placeHolder: 'Enter your password',
                      label: 'Password',
                      obscureText: signupController.showPassword.value,
                      onTap: signupController.toggleShowPassword,
                      showPasswordIcon: true,
                    );
                  }),
                  Obx(() {
                    return AppInput(
                      validator: (value) {
                        if (value == "") {
                          return "* Required";
                        } else if (value!.length < 8) {
                          return 'Password must contain at least 8 characters';
                        } else if (value !=
                            signupController.passwordController.text) {
                          return 'Password doesn\'t match';
                        } else if (!Utils.isValidPassword(value)) {
                          return "Must include an uppercase, lowercase, number, and special character (@#\$%^&+!=?*_-)";
                        } else {
                          return null;
                        }
                      },
                      errorLine: 2,
                      controller: signupController.confirmPasswordController,
                      onEnventSumbit: (value) {
                        signupController.confirmPasswordFocusNode.unfocus();
                      },
                      focusNode: signupController.confirmPasswordFocusNode,
                      placeHolder: 'Re-Enter your password',
                      label: 'Confirm password',
                      obscureText: signupController.showConfirmPassword.value,
                      onTap: signupController.toggleShowConfirmPassword,
                      showPasswordIcon: true,
                    );
                  }),
                  10.verticalSpace,
                  Obx(() {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            signupController.toggleCheck();
                          },
                          child: Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              border: Helper.border,
                              color: AppColors.backgroundColor,
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: CircleAvatar(
                              radius: 6,
                              backgroundColor:
                                  signupController.isTermsSelected.value
                                      ? Colors.amber
                                      : Colors.transparent,
                            ),
                          ),
                        ),
                        10.horizontalSpace,
                        Text(
                          'I accept to the Terms of Service & Privacy Policy',
                          style: urbanistFont(
                              color: const Color(0XffFFFFFF),
                              fontsize: 14,
                              fontweight: FontWeight.w600),
                        ),
                      ],
                    );
                  }),
                  27.verticalSpace,
                  Obx(() {
                    return !signupController.loading.value
                        ? AppButton(
                            text: "Sign Up",
                            backgroundColor: const Color(0xffFFCE00),
                            buttonLoader: false,
                            textColor: Colors.black,
                            onPress: () {
                              if (_formKey.currentState!.validate()) {
                                if (signupController.isTermsSelected.value) {
                                  signupController.confirmPasswordFocusNode
                                      .unfocus();

                                  signupController.signupApi();
                                } else {
                                  Utils.snackBar("Sign Up",
                                      "Please accept Terms & Conditions");
                                }
                              }
                            },
                          )
                        : const Center(
                            child: CircularProgressIndicator(
                              color: AppColors.kPrimary,
                            ),
                          );
                  }),
                  26.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Already have an account?',
                        style: urbanistFont(
                            fontsize: 16, fontweight: FontWeight.w700),
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.close(1);
                        },
                        child: Text(
                          'Sign In',
                          style: urbanistFont(
                            fontsize: 16,
                            fontweight: FontWeight.w600,
                            color: const Color(0xffFFCE00),
                            decorationstyle: TextDecorationStyle.dashed,
                            decorationcolor: Colors.amber,
                          ),
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

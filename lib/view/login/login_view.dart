// ignore_for_file: file_names
import 'dart:io';

import 'package:Fate/res/assets/assets_icons.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/app_input.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/utils/helper.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/view/forgot_password/forgot_password_screen.dart';
import 'package:Fate/view/signup/signup_screen.dart';
import 'package:Fate/viewModels/controller/login/login_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final logiController = Get.put(LoginController());
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BgWidget(
      children: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Center(
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    90.verticalSpace,
                    Text(
                      'Login',
                      style: urbanistFont(
                          color: const Color(0xffFFFFFF),
                          fontsize: 30,
                          fontweight: FontWeight.w700),
                    ),
                    16.verticalSpace,
                    Text(
                      'Enter your Credentials to Login \n  to your account',
                      style: urbanistFont(
                          color: const Color(0xffFFFFFF),
                          fontsize: 18,
                          fontweight: FontWeight.w400),
                      textAlign: TextAlign.center,
                    ),
                    24.verticalSpace,
                    AppInput(
                      controller: logiController.emailController.value,
                      placeHolder: 'Enter your email address',
                      label: 'Email',
                      postfixIcon: Image.asset('assets/sms.png'),
                      showPasswordIcon: false,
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
                    ),
                    Obx(() {
                      return AppInput(
                        controller: logiController.passwordController.value,
                        placeHolder: 'Enter your password',
                        label: 'Password',
                        obscureText: logiController.showPassword.value,
                        onTap: logiController.toggleShowPassword,
                        showPasswordIcon: true,
                        errorLine: 2,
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
                      );
                    }),
                    10.verticalSpace,
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Obx(() {
                                return GestureDetector(
                                  onTap: () {
                                    logiController.toggleIsRememberMe();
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
                                          logiController.isRememberMe.value
                                              ? Colors.amber
                                              : Colors.transparent,
                                    ),
                                  ),
                                );
                              }),
                              10.horizontalSpace,
                              Text(
                                'Remember me',
                                style: urbanistFont(
                                    color: const Color(0XffFFFFFF),
                                    fontsize: 14,
                                    fontweight: FontWeight.w600),
                              ),
                            ],
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const ForgotPassword(),
                                ),
                              );
                            },
                            child: Text(
                              'Forgot Password?',
                              style: urbanistFont(
                                  color: const Color(0XffFFFFFF),
                                  fontsize: 14,
                                  fontweight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                    ),
                    27.verticalSpace,
                    Obx(() {
                      return AppButton(
                        text: "Login",
                        backgroundColor: const Color(0xffFFCE00),
                        buttonLoader: logiController.loading.value,
                        onPress: () {
                          if (_formKey.currentState!.validate()) {
                            logiController.passwordFocusNode.value.unfocus();
                            logiController.loginApi();
                          }
                        },
                      );
                    }),
                    26.verticalSpace,
                    SizedBox(
                      height: 17.h,
                      width: 1.sw,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Image(
                            image: AssetImage('assets/Line 37.png'),
                          ),
                          20.horizontalSpace,
                          Text(
                            'Or',
                            style: urbanistFont(
                              fontsize: 14,
                              fontweight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          20.horizontalSpace,
                          Transform.flip(
                            flipX: true,
                            child: const Image(
                              image: AssetImage('assets/Line 37.png'),
                            ),
                          ),
                        ],
                      ),
                    ),
                    24.verticalSpace,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Platform.isAndroid
                            ? const SizedBox.shrink()
                            : SvgPicture.asset(AssetsIcons.appleSvg),
                        Platform.isAndroid
                            ? 0.horizontalSpace
                            : 20.horizontalSpace,
                        SvgPicture.asset(AssetsIcons.googleSvg),
                        20.horizontalSpace,
                        SvgPicture.asset(AssetsIcons.facebookSvg),
                      ],
                    ),
                    30.verticalSpace,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Dont have an account?',
                          style: urbanistFont(
                              fontsize: 16, fontweight: FontWeight.w700),
                        ),
                        GestureDetector(
                          onTap: () {
                            logiController.clearFields();
                            Get.to(() => const SignupScreen());
                          },
                          child: Text(
                            'SignUp',
                            style: urbanistFont(
                                fontsize: 16,
                                fontweight: FontWeight.w600,
                                color: const Color(0xffFFCE00)),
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
      ),
    );
  }
}

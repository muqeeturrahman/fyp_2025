import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/app_input.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/viewModels/controller/forgot_password/forgot_pass_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final forgotPasswordController = Get.put(ForgotPasswordController());
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BgWidget(
      children: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          leading: GestureDetector(
              onTap: () {
                Navigator.pop(context);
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
                    'Forgot password',
                    style: urbanistFont(
                        color: const Color(0xffFFFFFF),
                        fontsize: 30,
                        fontweight: FontWeight.w700),
                  ),
                  16.verticalSpace,
                  Text(
                    'Enter your email address  \n  to reset  your password',
                    style: urbanistFont(
                        color: const Color(0xffFFFFFF),
                        fontsize: 20,
                        fontweight: FontWeight.w500),
                    textAlign: TextAlign.center,
                  ),
                  24.verticalSpace,
                  AppInput(
                    controller: forgotPasswordController.emailController.value,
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
                  24.verticalSpace,
                  Obx(() {
                    return !forgotPasswordController.loading.value
                        ? AppButton(
                            text: "Continue",
                            backgroundColor: const Color(0xffFFCE00),
                            buttonLoader: false,
                            onPress: () {
                              if (_formKey.currentState!.validate()) {
                                forgotPasswordController.forgotPassword();
                              }
                              // Navigator.push(
                              //   context,
                              //   MaterialPageRoute(
                              //     builder: (context) => VerifyOtpScreen(
                              //         screentype: 'Forgotpassword', userEmail: ""),
                              //   ),
                              // );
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
    );
  }
}

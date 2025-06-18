// ignore_for_file: file_names

import 'dart:async';

import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:Fate/viewModels/controller/verify_otp/verify_otp_controller.dart';
import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pin_code_text_field/pin_code_text_field.dart';

class VerifyOtpScreen extends StatefulWidget {
  final String screentype;
  final String userEmail;
  const VerifyOtpScreen(
      {super.key, required this.screentype, required this.userEmail});

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final verifyOptController = Get.put(VerifyOptController());
  UserPreferences userPreferences = UserPreferences();
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      verifyOptController.countDownController.start();
    });
  }

  @override
  void dispose() {
    // verifyOptController.endTimer();
    // verifyOptController.countDownController.reset();

    super.dispose();
  }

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
                // userPreferences.getUserToken().then((value) {
                // });
              },
              child: Image.asset('assets/backbutton.png')),
        ),
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Text(
                  'One Time Password',
                  style: urbanistFont(
                      color: const Color(0xffFFFFFF),
                      fontsize: 30,
                      fontweight: FontWeight.w700),
                ),
                16.verticalSpace,
                Text(
                  'We have sent you an email containing \n6 digit of verification code. Please enter \n the code to verify your identity',
                  style: urbanistFont(
                      color: const Color(0xffFFFFFF),
                      fontsize: 17,
                      fontweight: FontWeight.w400),
                  textAlign: TextAlign.center,
                ),
                40.verticalSpace,
                PinCodeTextField(
                  autofocus: true,
                  controller: verifyOptController.pinController.value,
                  highlight: true,
                  maxLength: 6,
                  hasError: true,
                  onTextChanged: (text) {
                    debugPrint(text);
                    if (verifyOptController.pinController.value.text == "" ||
                        verifyOptController.pinController.value.text.length <
                            6) {
                      verifyOptController.hasError.value = true;
                      verifyOptController.errorText.value = "* Required";
                    } else {
                      verifyOptController.hasError.value = false;
                    }
                  },
                  onDone: (text) {
                    debugPrint(
                        "DONE CONTROLLER ${verifyOptController.pinController.value.text}");
                  },
                  pinBoxWidth: 50,
                  pinBoxHeight: 55,
                  wrapAlignment: WrapAlignment.spaceAround,
                  pinBoxDecoration: (borderColor, pinBoxColor,
                      {borderWidth = 50, radius = 10}) {
                    return BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: AppColors.backgroundColor,
                      border: !verifyOptController.hasError.value
                          ? const BorderDirectional(
                              start: BorderSide(
                                  color: AppColors.kPrimary, width: 1),
                              top: BorderSide(
                                  color: AppColors.kPrimary, width: 1))
                          : Border.all(color: AppColors.redColor, width: 1),
                    );
                  },
                  pinTextStyle: const TextStyle(
                      fontSize: 20.0, color: AppColors.whiteColor),
                  pinTextAnimatedSwitcherTransition:
                      ProvidedPinBoxTextAnimation.scalingTransition,
                  pinTextAnimatedSwitcherDuration:
                      const Duration(milliseconds: 100),
                  highlightAnimationBeginColor: Colors.black,
                  highlightAnimationEndColor: Colors.white12,
                  keyboardType: TextInputType.number,
                ),
                Obx(() {
                  return Visibility(
                    visible: verifyOptController.hasError.value,
                    child: Container(
                      width: 1.sw,
                      padding: EdgeInsets.symmetric(
                          horizontal: 20.w, vertical: 10.h),
                      child: Text(
                        verifyOptController.errorText.value.toString(),
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  );
                }),
                24.verticalSpace,
                Obx(() {
                  return !verifyOptController.loading.value
                      ? AppButton(
                          text: "Verify",
                          backgroundColor: const Color(0xffFFCE00),
                          buttonLoader: false,
                          onPress: () {
                            if (verifyOptController.hasError.value) {
                            } else {
                              verifyOptController.verifyOPT(widget.screentype);
                            }
                            // if (widget.screentype == "Forgotpassword") {
                            //   Navigator.push(
                            //     context,
                            //     MaterialPageRoute(
                            //       builder: (context) => const ResetPassword(),
                            //     ),
                            //   );
                            // } else {
                            //   Navigator.push(
                            //     context,
                            //     MaterialPageRoute(
                            //       builder: (context) =>
                            //           const CreateProfileVendorScreen(),
                            //     ),
                            //   );
                            // }
                          },
                        )
                      : const Center(
                          child: CircularProgressIndicator(
                            color: AppColors.kPrimary,
                          ),
                        );
                }),
                76.verticalSpace,
                Center(
                  child: CircularCountDownTimer(
                    duration: 60,
                    initialDuration: 1,
                    controller: verifyOptController.countDownController,
                    width: 200.w,
                    height: 170.h,
                    ringColor: Colors.grey[800]!,
                    ringGradient: null,
                    fillColor: AppColors.kPrimary,
                    fillGradient: null,
                    backgroundColor: Colors.transparent,
                    backgroundGradient: null,
                    strokeWidth: 15.0,
                    strokeCap: StrokeCap.round,
                    textStyle: const TextStyle(
                        fontSize: 33.0,
                        color: Colors.white,
                        fontWeight: FontWeight.bold),
                    textFormat: CountdownTextFormat.MM_SS,
                    isReverse: true,
                    isReverseAnimation: true,
                    isTimerTextShown: true,
                    autoStart: false,
                    onStart: () {
                      verifyOptController.isCountOver.value = true;
                    },
                    onComplete: () {
                      verifyOptController.isCountOver.value = false;
                    },
                    onChange: (String timeStamp) {
                      // debugPrint('Countdown Changed $timeStamp');
                    },
                  ),
                ),
                70.verticalSpace,
                Obx(() {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Didnt recieve a code? ',
                        style: urbanistFont(
                            fontsize: 16, fontweight: FontWeight.w700),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (!verifyOptController.isCountOver.value) {
                            verifyOptController.pinController.value.clear();
                            verifyOptController.hasError.value = true;
                            verifyOptController.errorText.value = "* Required";
                            verifyOptController.resendOPT(widget.userEmail);
                          }
                        },
                        child: Text(
                          'Resend',
                          style: urbanistFont(
                              fontsize: 16,
                              fontweight: FontWeight.w600,
                              color: verifyOptController.isCountOver.value
                                  ? AppColors.backgroundColor
                                  : AppColors.kPrimary),
                        ),
                      )
                    ],
                  );
                })
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/res/components/cancel_booking_dialog.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/utils/global.dart';
import 'package:Fate/view/Setting_screen/Terms_and_condition_vendor_screen.dart';
import 'package:Fate/view/Setting_screen/change_users_password_screen.dart';
import 'package:Fate/view/Setting_screen/privacy_and_policy_screen.dart';
import 'package:Fate/viewModels/controller/setting/setting_controller.dart';
import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  final settingController = Get.put(SettingController());

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BgWidget(
      children: SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.transparentcolor,
          appBar: AppBar(
            centerTitle: true,
            title: Text(
              'Settings',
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
            margin: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.only(
                    left: 23.r,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(21),
                    color: AppColors.backgroundColor,
                  ),
                  width: 363.w,
                  height: 74.h,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Notifications",
                        style: urbanistFont(
                            fontsize: 18, fontweight: FontWeight.w600),
                      ),
                      Obx(() {
                        return Transform.scale(
                          scale: 0.50,
                          child: AnimatedToggleSwitch<bool>.dual(
                            current: notificationONOFF.value,
                            first: false,
                            second: true,
                            spacing: 0.0,
                            onChanged: (i) async {
                              settingController.toggleNotification();
                            },
                            loading: settingController
                                .notificationONOFFLoading.value,
                            style: ToggleStyle(
                                backgroundColor:
                                    notificationONOFF.value == true &&
                                            settingController
                                                    .notificationONOFFLoading
                                                    .value ==
                                                false
                                        ? Colors.amber
                                        : Colors.black45,
                                borderColor: Colors.transparent,
                                indicatorColor: Colors.white,
                                indicatorBoxShadow: [
                                  const BoxShadow(
                                      blurStyle: BlurStyle.outer,
                                      color: Colors.grey,
                                      blurRadius: 5,
                                      spreadRadius: 1)
                                ],
                                indicatorBorder: Border.all(
                                  color: Colors.white,
                                )),
                            onTap: (props) async {
                              settingController.toggleNotification();
                            },
                            loadingIconBuilder: (context, global) {
                              return const CircularProgressIndicator(
                                color: Colors.amber,
                                strokeWidth: 5,
                              );
                            },
                          ),
                        );
                        // return Transform.scale(
                        //   scale: 0.65,
                        //   child: CupertinoSwitch(
                        //     activeColor: Colors.amber,
                        //     focusColor: AppColors.purpleColor,
                        //     onChanged: (value) {
                        //       settingController.notificationSubject.add(null);
                        //     },
                        //     value: notificationONOFF.value,
                        //   ),
                        // );
                      }),
                    ],
                  ),
                ),
                16.verticalSpace,
                GestureDetector(
                  onTap: () {
                    Get.to(() => ChangeUsersPasswordScreen(
                        settingController: settingController)); //
                  },
                  child: Container(
                    padding: EdgeInsets.only(
                      left: 23.r,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(21),
                      color: AppColors.backgroundColor,
                    ),
                    width: 363.w,
                    height: 74.h,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 20),
                          child: Text(
                            "Change Password",
                            style: urbanistFont(
                                fontsize: 18, fontweight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                16.verticalSpace,
                GestureDetector(
                  onTap: () {
                    Get.to(() => const TermsAndConditionVendorScreen());
                  },
                  child: Container(
                    padding: EdgeInsets.only(
                      left: 23.r,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(21),
                      color: AppColors.backgroundColor,
                    ),
                    width: 363.w,
                    height: 74.h,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 20),
                          child: Text(
                            "Terms & Conditions",
                            style: urbanistFont(
                                fontsize: 18, fontweight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                16.verticalSpace,
                GestureDetector(
                  onTap: () {
                    Get.to(() => const PrivacyAndPolicyVendorScreen());
                  },
                  child: Container(
                    padding: EdgeInsets.only(
                      left: 23.r,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(21),
                      color: AppColors.backgroundColor,
                    ),
                    width: 363.w,
                    height: 74.h,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 20),
                          child: Text(
                            "Privacy & Policy",
                            style: urbanistFont(
                                fontsize: 18, fontweight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                16.verticalSpace,
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    padding: EdgeInsets.only(
                      left: 23.r,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(21),
                      color: AppColors.backgroundColor,
                    ),
                    width: 363.w,
                    height: 74.h,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 20),
                          child: Text(
                            "Change Location",
                            style: urbanistFont(
                                fontsize: 18, fontweight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Obx(() {
              return AppButton(
                text: 'Delete Account',
                textColor: AppColors.blackColor,
                backgroundColor: Colors.amber,
                buttonLoader: settingController.loading.value,
                onPress: () {
                  showDialog(
                      barrierColor: Colors.black,
                      context: context,
                      builder: (BuildContext context) {
                        return Obx(() {
                          return CancelBookingDialog(
                            isLoading: settingController.loading.value,
                            ontap1: () {
                              settingController.deleteAccount();
                            },
                            ontap2: () {
                              Get.close(1);
                            },
                            text1: 'Delete Account',
                            text2: 'Are you sure you want to Delete Account?',
                          );
                        });
                      });
                },
              );
            }),
          ),
        ),
      ),
    );
  }
}

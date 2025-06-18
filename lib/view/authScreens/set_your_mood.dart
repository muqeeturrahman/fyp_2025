import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/utils/app_keys.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/view/authScreens/choose_your_group_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';

class SetYourMoodScreen extends StatelessWidget {
  const SetYourMoodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BgWidget(
      children: SafeArea(
          child: Scaffold(
        backgroundColor: AppColors.transparentcolor,
        appBar: AppBar(
          backgroundColor: AppColors.transparentcolor,
          leading: GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Image.asset(AssetsImages.backbutton)),
        ),
        body: Center(
          child: SizedBox(
            height: 0.6.sh,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Set Your Vibes',
                  style:
                      urbanistFont(fontsize: 24, fontweight: FontWeight.w600),
                ),
                24.verticalSpace,
                Container(
                  height: 196.h,
                  width: 196.h,
                  decoration: const BoxDecoration(
                    color: AppColors.backgroundColor,
                    shape: BoxShape.circle,
                    border: GradientBoxBorder(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFFFFCE00),
                          Colors.black,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      width: 1,
                    ),
                  ),
                  child: Image.asset(AssetsImages.emoji),
                ),
                23.verticalSpace,
                Text(
                  'Set your mood and find the best activity.',
                  style:
                      urbanistFont(fontsize: 15, fontweight: FontWeight.w400),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(12.0),
          child: AppButton(
            onPress: () {
              Get.to(() => const ChooseYourGroupScreen(
                    from: AppKeys.setMoodKey,
                  ));
            },
            text: 'Continue',
            fontsize: 16,
            fontweight: FontWeight.w600,
            backgroundColor: Colors.amber,
            textColor: AppColors.blackColor,
          ),
        ),
      )),
    );
  }
}

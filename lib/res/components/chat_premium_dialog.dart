import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ChatPremiumDialog extends StatelessWidget {
  final String text1;
  final String text2;
  final String textofbutton;
  final VoidCallback onpress;

  const ChatPremiumDialog(
      {super.key,
      required this.text1,
      required this.text2,
      required this.onpress,
      required this.textofbutton});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.zero,
      backgroundColor: Colors.transparent,
      child: Container(
        height: 333.h,
        width: 345.w,
        decoration: BoxDecoration(
          color: const Color(0xFF161616),
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: const Color(0xFF947700).withOpacity(0.7),
            width: 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Image.asset('assets/cancelimage.png')),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/chatimagepremium.png'),
              ],
            ),
            10.verticalSpace,
            Text(
              text1,
              style: urbanistFont(fontsize: 18, fontweight: FontWeight.w700),
            ),
            10.verticalSpace,
            Text(
              text2,
              textAlign: TextAlign.center,
              style: urbanistFont(fontsize: 16, fontweight: FontWeight.w400),
            ),
            12.verticalSpace,
            AppButton(
              text: textofbutton,
              textColor: AppColors.blackColor,
              backgroundColor: Colors.amber,
              onPress: onpress,
            ),
          ],
        ),
      ),
    );
  }
}

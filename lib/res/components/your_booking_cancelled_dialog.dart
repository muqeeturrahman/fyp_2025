import 'package:Fate/utils/fonts.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class YourBookingCancelled extends StatelessWidget {
  final String text1;
  final String text2;
  final String textbutton;
  final VoidCallback onpress;

  const YourBookingCancelled(
      {super.key,
      required this.text1,
      required this.text2,
      required this.textbutton,
      required this.onpress});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.zero,
      backgroundColor: Colors.transparent,
      child: Container(
        height: 236.h,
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
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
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
            20.verticalSpace,
            AppButton(
              onPress: onpress,
              text: textbutton,
              textColor: Colors.black,
              backgroundColor: Colors.amber,
              verticalMargin: 15,
            ),
          ],
        ),
      ),
    );
  }
}

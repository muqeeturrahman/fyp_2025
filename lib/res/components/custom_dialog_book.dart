import 'package:Fate/utils/fonts.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomDialog extends StatelessWidget {
  const CustomDialog({super.key});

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
          borderRadius: BorderRadius.circular(10.r),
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
              '  Booking Has\nBeen Scheduled ',
              style: urbanistFont(fontsize: 18, fontweight: FontWeight.w700),
            ),
            30.verticalSpace,
            AppButton(
              text: 'Continue',
              backgroundColor: Colors.amber,
              textColor: Colors.black,
              verticalMargin: 20,
              onPress: () {
                Get.close(3);
              },
            )
          ],
        ),
      ),
    );
  }
}

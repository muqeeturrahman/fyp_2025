import 'package:Fate/res/components/row_button.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionPopUp extends StatelessWidget {
  final String title;
  final String description;

  const PermissionPopUp({super.key, required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 236.h,
      padding: EdgeInsets.all(10.w),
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
            title.toString(),
            style: urbanistFont(fontsize: 18, fontweight: FontWeight.w700),
          ),
          10.verticalSpace,
          Text(
            description.toString(),
            textAlign: TextAlign.center,
            style: urbanistFont(fontsize: 13, fontweight: FontWeight.w400),
          ),
          RowButton(
            ontap1: () {
              openAppSettings();
              Get.close(1);
            },
            ontap2: () {
              Get.close(1);
            },
            textone: 'Open Setting',
            texttwo: 'Close',
          )
        ],
      ),
    );
  }
}

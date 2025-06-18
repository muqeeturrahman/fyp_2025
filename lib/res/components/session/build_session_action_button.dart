import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/cancel_booking_dialog.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/viewModels/controller/users_controllers/seassion/session_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

Widget buildSessionActionButton(
  BuildContext context, {
  required String title,
  required String dialogText,
  required RxBool isLoading,
  required VoidCallback onConfirm,
  required SessionController sessionController,
}) {
  return Obx(() => sessionController.angle.value == 0.0
      ? Positioned(
          right: 20,
          child: GestureDetector(
            onTap: () => _showConfirmationDialog(
              context,
              title: title,
              dialogText: dialogText,
              isLoading: isLoading,
              onConfirm: onConfirm,
            ),
            child: Container(
              height: 51.h,
              width: 100,
              decoration: BoxDecoration(
                color: AppColors.backgroundColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(
                  title,
                  style: urbanistFont(
                    fontsize: 14,
                    fontweight: FontWeight.w400,
                  ),
                ),
              ),
            ),
          ),
        )
      : Container());
}

void _showConfirmationDialog(
  BuildContext context, {
  required String title,
  required String dialogText,
  required RxBool isLoading,
  required VoidCallback onConfirm,
}) {
  showDialog(
    barrierColor: Colors.black,
    context: context,
    builder: (BuildContext context) {
      return Obx(() {
        return CancelBookingDialog(
          isLoading: isLoading.value,
          text1: title,
          text2: dialogText,
          ontap1: onConfirm,
          ontap2: () => Get.close(1),
        );
      });
    },
  );
}

import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/row_button.dart';
import 'package:Fate/utils/fonts.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CancelBookingDialog extends StatefulWidget {
  final String text1;
  final String text2;
  final VoidCallback ontap1;
  final VoidCallback ontap2;
  final bool? isLoading;
  const CancelBookingDialog(
      {super.key,
      required this.text1,
      required this.text2,
      required this.ontap1,
      required this.ontap2,
      this.isLoading = false});

  @override
  State<CancelBookingDialog> createState() => _CancelBookingDialogState();
}

class _CancelBookingDialogState extends State<CancelBookingDialog> {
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
              widget.text1,
              style: urbanistFont(fontsize: 18, fontweight: FontWeight.w700),
            ),
            10.verticalSpace,
            Text(
              widget.text2,
              textAlign: TextAlign.center,
              style: urbanistFont(fontsize: 16, fontweight: FontWeight.w400),
            ),
            !widget.isLoading!
                ? RowButton(
                    ontap1: widget.ontap1,
                    ontap2: widget.ontap2,
                    textone: 'Yes',
                    texttwo: 'No',
                  )
                : Column(
                    children: [
                      10.verticalSpace,
                      const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.kPrimary,
                        ),
                      ),
                    ],
                  ),
          ],
        ),
      ),
    );
  }
}

import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/app_input.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class JoinSessionDialog extends StatefulWidget {
  final String title;
  final String sunTitle;
  final String buttonTitle;
  final TextEditingController controller;
  final VoidCallback onSubmit;
  final bool? isLoading;
  const JoinSessionDialog({
    super.key,
    required this.title,
    required this.sunTitle,
    required this.buttonTitle,
    required this.controller,
    required this.onSubmit,
    this.isLoading = false,
  });

  @override
  State<JoinSessionDialog> createState() => _JoinSessionDialogState();
}

class _JoinSessionDialogState extends State<JoinSessionDialog> {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.zero,
      backgroundColor: Colors.transparent,
      child: Container(
        height: 250.h,
        width: 345.w,
        decoration: BoxDecoration(
          color: const Color(0xFF161616),
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: const Color(0xFF947700).withOpacity(0.7),
            width: 1,
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                15.verticalSpace,
                Text(
                  widget.title,
                  style:
                      urbanistFont(fontsize: 18, fontweight: FontWeight.w700),
                ),
                20.verticalSpace,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Text(
                    widget.sunTitle,
                    textAlign: TextAlign.center,
                    style:
                        urbanistFont(fontsize: 14, fontweight: FontWeight.w400),
                  ),
                ),
                10.verticalSpace,
                AppInput(
                  controller: widget.controller,
                  placeHolder: "Enter session code",
                  bottomMargin: 15,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: AppButton(
                    onPress: widget.onSubmit,
                    text: widget.buttonTitle,
                    backgroundColor: Colors.amber,
                    textColor: Colors.black,
                    minWidth: 1.sw,
                    horizontalMargin: 0,
                    verticalMargin: 13,
                    buttonLoader: widget.isLoading,
                  ),
                ),
                20.verticalSpace,
              ],
            ),
            Positioned(
              right: 10,
              top: 10,
              child: GestureDetector(
                onTap: () {
                  Get.close(1);
                },
                child: Image.asset(AssetsImages.cancelicon),
              ),
            )
          ],
        ),
      ),
    );
  }
}

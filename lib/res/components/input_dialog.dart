import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/app_input.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class InputDialog extends StatefulWidget {
  final String title;
  final String subTitle;
  final String buttonTitle;
  final TextEditingController controller;
  final String? placeHolder;
  final VoidCallback onSubmit;
  final VoidCallback? onClose;
  final bool? isLoading;
  final GlobalKey formKey;
  const InputDialog({
    super.key,
    required this.title,
    required this.subTitle,
    required this.buttonTitle,
    required this.controller,
    required this.onSubmit,
    required this.formKey,
    this.onClose,
    this.placeHolder,
    this.isLoading = false,
  });

  @override
  State<InputDialog> createState() => _InputDialogState();
}

class _InputDialogState extends State<InputDialog> {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.zero,
      backgroundColor: Colors.transparent,
      child: Container(
        height: 270.h,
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
            SizedBox(
              child: Form(
                key: widget.formKey,
                child: Column(
                  children: [
                    15.verticalSpace,
                    Text(
                      widget.title,
                      style: urbanistFont(
                          fontsize: 20.sp, fontweight: FontWeight.w700),
                    ),
                    20.verticalSpace,
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Text(
                        widget.subTitle,
                        textAlign: TextAlign.center,
                        style: urbanistFont(
                            fontsize: 16.sp, fontweight: FontWeight.w400),
                      ),
                    ),
                    10.verticalSpace,
                    AppInput(
                      controller: widget.controller,
                      placeHolder: widget.placeHolder ?? "",
                      bottomMargin: 15,
                      verticalPadding: 18,
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "* Required";
                        } else if (int.tryParse(value) == null) {
                          return "Invalid number";
                        } else {
                          return null;
                        }
                      },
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
              ),
            ),
            Positioned(
              right: 10,
              top: 10,
              child: GestureDetector(
                onTap: widget.onClose ?? () => Get.close(1),
                child: Image.asset(AssetsImages.cancelicon),
              ),
            )
          ],
        ),
      ),
    );
  }
}

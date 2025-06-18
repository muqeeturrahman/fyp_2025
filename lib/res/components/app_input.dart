import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class AppInput extends StatelessWidget {
  const AppInput({
    required this.placeHolder,
    this.error = '',
    this.label = '',
    this.keyboardType,
    this.controller,
    this.showPasswordIcon = false,
    this.onTap,
    this.obscureText = false,
    this.isAutoValidate = false,
    this.validator,
    this.enabled,
    this.horizontalMargin = 20,
    this.bottomMargin = 20,
    this.verticalPadding = 20,
    this.maxLines = 1,
    this.maxLenght = 100,
    this.prefixIcon,
    this.postfixIcon,
    this.onChanged,
    this.onEnventSumbit,
    this.textarea = true,
    this.errorLine = 1,
    this.backColor,
    this.inputWidth,
    this.isCounterText = false,
    this.isAutoFocus = false,
    this.borderColor = const Color(0xFF947700),
    this.focusNode,
    this.readOnly = false,
    super.key,
  });

  final String placeHolder;
  final String? label;
  final TextInputType? keyboardType;
  final TextEditingController? controller;
  final bool? showPasswordIcon;
  final VoidCallback? onTap;
  final bool? obscureText;
  final bool isAutoValidate;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function(String)? onEnventSumbit;
  final bool? enabled;
  final double? horizontalMargin;
  final double? bottomMargin;
  final double? verticalPadding;
  final double? inputWidth;
  final int? maxLines;
  final int? maxLenght;
  final Widget? prefixIcon;
  final Widget? postfixIcon;
  final String error;
  final bool textarea;
  final Color? backColor;
  final bool isCounterText;
  final bool isAutoFocus;
  final Color? borderColor;
  final FocusNode? focusNode;
  final int? errorLine;
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    final customInputDecoration = InputDecoration(
      prefixIcon: prefixIcon,
      counterText: isCounterText ? null : '',
      filled: true,
      fillColor: AppColors.inputBgColor,
      hintText: placeHolder,
      iconColor: const Color(0xFFD4DDE5),
      contentPadding:
          EdgeInsets.symmetric(horizontal: 20, vertical: verticalPadding!),
      border: const OutlineInputBorder(),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: borderColor!),
        borderRadius: BorderRadius.circular(
          25.r,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: borderColor!,
        ),
        borderRadius: BorderRadius.circular(
          25.r,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: const BorderSide(
          color: Colors.red,
        ),
        borderRadius: BorderRadius.circular(
          25.r,
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: const BorderSide(
          color: Colors.red,
        ),
        borderRadius: BorderRadius.circular(
          25.r,
        ),
      ),
      disabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(
          color: Colors.grey,
        ),
        borderRadius: BorderRadius.circular(
          8.r,
        ),
      ),
      hintStyle: textarea
          ? urbanistFont(
              color: const Color(0xFFBDBDBD), fontweight: FontWeight.w400)
          : TextStyle(
              color: Colors.black,
              fontSize: 10.sp,
              fontFamily: 'Nunito',
            ),
      suffixIcon: showPasswordIcon!
          ? InkWell(
              onTap: onTap,
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  5.sp,
                  5.sp,
                  2.sp,
                  5.sp,
                ),
                child: !obscureText!
                    ? const Icon(
                        Icons.remove_red_eye_outlined,
                        color: Color(0xFFCACACA),
                      )
                    : const Icon(
                        FontAwesomeIcons.eyeSlash,
                        size: 18,
                        color: Color(0xFFCACACA),
                      ),
              ),
            )
          : postfixIcon,
      errorText: error.isEmpty ? null : error,
      errorMaxLines: errorLine,
      errorStyle: TextStyle(
        color: Colors.red,
        fontSize: 12.sp,
      ),
      counterStyle: TextStyle(
        fontSize: 12.sp,
        color: Colors.white,
      ),
    );

    return Container(
      width: inputWidth,
      margin: EdgeInsets.fromLTRB(
        horizontalMargin!,
        0,
        horizontalMargin!,
        bottomMargin!,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label! == '')
            Container()
          else
            Container(
              margin: const EdgeInsets.only(left: 8),
              child: Text(
                label!,
                style: urbanistFont(
                    fontsize: 14,
                    fontweight: FontWeight.w600,
                    color: Colors.white),
              ),
            ),
          8.verticalSpace,
          Container(
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
            child: TextFormField(
              focusNode: focusNode,
              readOnly: readOnly,
              onFieldSubmitted: onEnventSumbit,
              autofocus: isAutoFocus,
              style: TextStyle(
                color: Colors.white,
                fontSize: 14.sp,
              ),
              
              keyboardType: keyboardType,
              controller: controller,
              onChanged: onChanged,
              decoration: customInputDecoration,
              obscureText: obscureText!,
              validator: validator,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              enabled: enabled,
              maxLines: maxLines,
              maxLength: maxLenght,
            ),
          ),
        ],
      ),
    );
  }
}

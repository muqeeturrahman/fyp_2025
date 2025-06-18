import 'package:Fate/utils/fonts.dart';
import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    required this.text,
    this.onPress,
    this.backgroundColor,
    this.buttonLoader = false,
    this.textColor = Colors.white,
    this.horizontalMargin = 20,
    this.verticalMargin = 12,
    this.minWidth = 390.0, // Set the minimum width
    this.borderColor,
    super.key,
    this.fontsize = 16.0,
    this.fontweight = FontWeight.w600,
  });

  final VoidCallback? onPress;
  final String text;
  final Color? backgroundColor;
  final Color? textColor;
  final bool? buttonLoader;
  final double? horizontalMargin;
  final double? verticalMargin;
  final double minWidth; // Minimum width property
  final Color? borderColor;
  final double fontsize;
  final FontWeight fontweight;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: horizontalMargin!,
      ),
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          // final buttonWidth = constraints.maxWidth < minWidth
          //     ? minWidth // Use minWidth if available width is less
          //     : constraints.maxWidth; // Use available width if greater

          return ElevatedButton(
            style: ElevatedButton.styleFrom(
              disabledBackgroundColor: backgroundColor,
              backgroundColor: backgroundColor,

              shape: RoundedRectangleBorder(
                side: BorderSide(color: borderColor ?? Colors.transparent),
                borderRadius: BorderRadius.circular(
                  100,
                ),
              ),
              textStyle: urbanistFont(
                color: textColor,
                fontsize: 18,
                fontweight: FontWeight.w600,
              ),

              padding: EdgeInsets.symmetric(
                vertical: verticalMargin!,
              ),
              elevation: 0,
              minimumSize:
                  Size(minWidth == 0 ? 0 : minWidth, 0), // Set the button width
            ),
            onPressed: buttonLoader! ? null : onPress,
            child: buttonLoader!
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      color: Colors.black,
                      strokeWidth: 1,
                    ),
                  )
                : Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: minWidth == 0 ? 15 : 0),
                    child: Text(
                      text,
                      style: urbanistFont(
                        color: textColor,
                        fontsize: fontsize,
                        fontweight: fontweight,
                      ),
                    ),
                  ),
          );
        },
      ),
    );
  }
}

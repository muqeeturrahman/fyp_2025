import 'package:Fate/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NetworkImageExceptionWidget extends StatelessWidget {
  final void Function()? onPress;
  final double exceptionWidget;
  final double iconSize;
  final bool showRetryText;
  final bool showErrorText;

  const NetworkImageExceptionWidget({
    super.key,
    this.onPress,
    this.exceptionWidget = 0.9,
    this.iconSize = 50.0,
    this.showRetryText = true,
    this.showErrorText = true,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPress,
      child: Container(
        height: 200.sh,
        width: exceptionWidget.sw,
        color: Colors.black54,
        alignment: Alignment.center,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, color: Colors.red, size: iconSize),
            showErrorText ? 5.verticalSpace : 0.verticalSpace,
            showErrorText
                ? Text(
                    'Couldn\'t load image.${showRetryText ? "\nTap to retry" : ""}',
                    textAlign: TextAlign.center,
                    style: urbanistFont(
                      fontsize: 12.sp,
                      fontweight: FontWeight.w600,
                    ),
                  )
                : const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}

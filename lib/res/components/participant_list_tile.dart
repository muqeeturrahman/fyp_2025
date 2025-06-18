import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/four_square_components/network_image_exception_widget.dart';
import 'package:Fate/res/components/four_square_components/network_image_progress_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ParticipantListTile extends StatelessWidget {
  const ParticipantListTile({
    super.key,
    required this.image,
    required this.name,
    required this.onTap,
    required this.text,
    required this.backgroundcolor,
    required this.buttonBordercolor,
    required this.textcolor,
    required this.textStyle,
  });

  final String image;
  final String name;
  final String text;
  final Color backgroundcolor;
  final Color buttonBordercolor;
  final Color textcolor;
  final TextStyle textStyle;

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          child: Row(
            children: [
              image.contains("http")
                  ? Container(
                      width: 40.r,
                      height: 40.r,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.kPrimary, width: 1),
                        boxShadow: const [
                          BoxShadow(
                              color: AppColors.kPrimaryShadowColor,
                              blurRadius: 10,
                              spreadRadius: 1)
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(100.r),
                        child: Image.network(
                          image,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return NetworkImageProgressIndicator(
                              loadingProgress: loadingProgress,
                            );
                          },
                          errorBuilder: (context, exception, stackTrace) {
                            return const NetworkImageExceptionWidget(
                              showRetryText: false,
                              showErrorText: false,
                              iconSize: 30,
                            );
                          },
                        ),
                      ),
                    )
                  : CircleAvatar(
                      radius: 20,
                      backgroundColor: AppColors.transparentcolor,
                      backgroundImage: AssetImage(image),
                    ),
              15.horizontalSpace,
              SizedBox(
                // color: Colors.amber,
                width: 160.w,
                child: Text(
                  name,
                  style: (textStyle),
                  // TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
        10.horizontalSpace,
        AppButton(
          text: text,
          minWidth: 75.w,
          verticalMargin: 8,
          backgroundColor: backgroundcolor,
          textColor: textcolor,
          onPress: onTap,
          borderColor: buttonBordercolor,
          fontsize: 13.sp,
          horizontalMargin: 0,
        ),
        10.horizontalSpace,
      ],
    );
  }
}

import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/four_square_components/network_image_exception_widget.dart';
import 'package:Fate/res/components/four_square_components/network_image_progress_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomListTile extends StatelessWidget {
  const CustomListTile({
    super.key,
    required this.image,
    required this.name,
    required this.onTap,
    required this.text,
    required this.backgroundcolor,
    required this.textcolor,
    required this.textStyle,
    this.isjoined = true,
    this.loading = false,
    this.hideActionButton = false,
  });

  final String image;
  final String name;
  final String text;
  final Color backgroundcolor;
  final Color textcolor;
  final TextStyle textStyle;
  final bool isjoined;
  final bool? loading;
  final bool hideActionButton;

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
                      width: 60.r,
                      height: 60.r,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade400,
                        borderRadius: BorderRadius.circular(100.r),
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
                              iconSize: 40,
                            );
                          },
                        ),
                      ),
                    )
                  : CircleAvatar(
                      radius: 25,
                      backgroundColor: AppColors.transparentcolor,
                      backgroundImage: AssetImage(image),
                    ),
              10.horizontalSpace,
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
        hideActionButton
            ? SizedBox.shrink()
            : AppButton(
                text: isjoined ? "✔️" : text,
                minWidth: 70,
                verticalMargin: 8,
                backgroundColor: backgroundcolor,
                textColor: textcolor,
                onPress: onTap,
                buttonLoader: loading,
              )
      ],
    );
  }
}

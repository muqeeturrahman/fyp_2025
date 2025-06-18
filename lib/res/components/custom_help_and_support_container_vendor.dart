import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomHelpAndSupport extends StatelessWidget {
  final String textforstatus;
  final String open;
  final String date;
  final String problemtext;
  final String facingissue;

  const CustomHelpAndSupport(
      {super.key,
      required this.textforstatus,
      required this.open,
      required this.date,
      required this.problemtext,
      required this.facingissue});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        height: 108.h,
        width: 363.w,
        decoration: BoxDecoration(
          color: AppColors.backgroundColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: textforstatus,
                          style: urbanistFont(
                            fontweight: FontWeight.w400,
                            fontsize: 12,
                          ),
                        ),
                        TextSpan(
                          text: open,
                          style: urbanistFont(
                            fontweight: FontWeight.w700,
                            fontsize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    date,
                    style: urbanistFont(
                      fontweight: FontWeight.w400,
                      fontsize: 12,
                    ),
                  ),
                ],
              ),
              5.verticalSpace,
              Image.asset('assets/lineimage.png'),
              7.verticalSpace,
              Text(
                problemtext,
                style: urbanistFont(
                    fontweight: FontWeight.w400,
                    fontsize: 14,
                    color: Colors.amber),
              ),
              6.verticalSpace,
              Text(
                facingissue,
                style: urbanistFont(
                  fontweight: FontWeight.w400,
                  fontsize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

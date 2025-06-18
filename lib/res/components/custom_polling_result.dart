import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomPollingResult extends StatefulWidget {
  final String percentage;
  final double value;
  const CustomPollingResult(
      {super.key, required this.percentage, required this.value});

  @override
  State<CustomPollingResult> createState() => _CustomPollingResultState();
}

class _CustomPollingResultState extends State<CustomPollingResult> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          height: 137.h,
          decoration: BoxDecoration(
            color: AppColors.backgroundColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              Container(
                margin:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
                child: Row(
                  children: [
                    Image.asset(
                      'assets/user1.png',
                      width: 30,
                    ),
                    10.horizontalSpace,
                    Text(
                      'GenX Act',
                      style: urbanistFont(
                          fontsize: 16, fontweight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
              Text(
                'Gaming Activity -  Call of Duty competition ',
                style: urbanistFont(fontsize: 16, fontweight: FontWeight.w600),
              ),
              10.verticalSpace,
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: Stack(
                        children: [
                          LinearProgressIndicator(
                            backgroundColor: const Color(0xff2F2F2F),
                            value: widget.value,
                            minHeight: 12,
                            borderRadius: BorderRadius.circular(20.r),
                            color: Colors.amber,
                          )
                        ],
                      ),
                    ),
                    5.horizontalSpace,
                    Text(
                      widget.percentage,
                      style: urbanistFont(
                          fontsize: 16, fontweight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/utils/fonts.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdManagementCustomCard extends StatefulWidget {
  const AdManagementCustomCard({super.key});

  @override
  State<AdManagementCustomCard> createState() => _EventsCustomCardState();
}

class _EventsCustomCardState extends State<AdManagementCustomCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 330.h,
      width: 363.w,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.backgroundColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.bordercolor.withOpacity(0.5)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 6),
                height: 149.h,
                width: 351.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border:
                      Border.all(color: AppColors.bordercolor.withOpacity(0.5)),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    'assets/cardpic.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                top: 20,
                left: 20,
                child: Container(
                  height: 24.h,
                  width: 66.w,
                  decoration: BoxDecoration(
                    color: const Color(0xff48C857).withOpacity(0.3),
                    border: Border.all(
                      color: const Color(0xff48C857),
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 8.h,
                        width: 8.w,
                        decoration: const BoxDecoration(
                            color: Color(0xff28B446), shape: BoxShape.circle),
                      ),
                      5.horizontalSpace,
                      Text(
                        'Active',
                        style: urbanistFont(
                            fontsize: 12, fontweight: FontWeight.w400),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          5.verticalSpace,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been..',
              style: urbanistFont(fontsize: 12, fontweight: FontWeight.w400),
            ),
          ),
          20.verticalSpace,
          AppButton(
            text: 'Deactivate',
            backgroundColor: Colors.amber,
            textColor: AppColors.blackColor,
            onPress: () {},
            verticalMargin: 15,
          ),
        ],
      ),
    );
  }
}

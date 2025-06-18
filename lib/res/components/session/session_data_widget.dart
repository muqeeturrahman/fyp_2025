import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SessionDataWidget extends StatelessWidget {
  final String sessionName;
  final String date;
  final String memberCount;
  final Color tipColor;

  const SessionDataWidget({
    super.key,
    required this.sessionName,
    required this.date,
    required this.memberCount,
    required this.tipColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 16),
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      width: 1.sw,
      decoration: BoxDecoration(
        color: AppColors.backgroundColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            sessionName,
            style: urbanistFont(
                fontsize: 18, fontweight: FontWeight.w500, color: Colors.amber),
          ),
          14.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Text(
                      'Created on',
                      style: urbanistFont(
                        fontsize: 10,
                        fontweight: FontWeight.w400,
                      ),
                    ),
                  ),
                  Text(
                    date,
                    style: urbanistFont(
                      fontsize: 10,
                      fontweight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Container(
                height: 29.h,
                width: 109.w,
                decoration: BoxDecoration(
                  color: tipColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.grey.shade900, width: 2),
                ),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          image: const DecorationImage(
                            image: AssetImage(AssetsImages.groupImgae),
                          ),
                        ),
                      ),
                      5.horizontalSpace,
                      Text(
                        '$memberCount Members',
                        style: urbanistFont(
                            fontsize: 10, fontweight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}

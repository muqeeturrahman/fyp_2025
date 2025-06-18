import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ViewVoteSkeleton extends StatelessWidget {
  final bool loading;
  const ViewVoteSkeleton({
    required this.loading,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: loading,
      effect: ShimmerEffect(
        highlightColor: Colors.white,
        baseColor: const Color(0xFF707070),
      ),
      child: Container(
        width: 1.sw,
        padding: EdgeInsets.symmetric(
          horizontal: 20.w,
          vertical: 15.h,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 1.sw,
              color: const Color.fromARGB(255, 20, 20, 20),
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
              child: Text(
                "dummy text",
                style: urbanistFont(
                  fontsize: 16.sp,
                  fontweight: FontWeight.w600,
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                5.verticalSpace,
                ListView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: EdgeInsets.symmetric(vertical: 5.h),
                      color: const Color.fromARGB(255, 20, 20, 20),
                      child: Column(
                        children: [
                          Container(
                            margin: EdgeInsets.symmetric(vertical: 5.h),
                            padding: EdgeInsets.only(
                                bottom: 10.h, right: 10.w, left: 10.w),
                            width: 1.sw,
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  color: AppColors.darkGray,
                                  width: 2,
                                ),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: 45,
                                      height: 45,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(5.r),
                                        ),
                                        color: AppColors.backgroundColor,
                                        border: Border(
                                          right: BorderSide(
                                              color: AppColors.whiteColor,
                                              width: 0.6),
                                        ),
                                        image: DecorationImage(
                                          image: AssetImage('assets/user1.png'),
                                        ),
                                      ),
                                    ),
                                    10.horizontalSpace,
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "dummy text",
                                          style: urbanistFont(
                                            fontsize: 12,
                                            fontweight: FontWeight.w400,
                                            color: AppColors.whiteColor,
                                          ),
                                        ),
                                        SizedBox(
                                          width: 180,
                                          child: LinearProgressIndicator(
                                            borderRadius:
                                                BorderRadius.circular(20.r),
                                            color: Colors.transparent,
                                            backgroundColor: AppColors.darkGray,
                                            value: 0,
                                          ),
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      'dummy text ',
                                      style: urbanistFont(
                                        fontsize: 10.sp,
                                        fontweight: FontWeight.w500,
                                        color: AppColors.whiteColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          ListView.builder(
                            physics: NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: 1,
                            itemBuilder: (context, profileIndex) {
                              return ListTile(
                                leading: Container(
                                  width: 40.r,
                                  height: 40.r,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20.r),
                                    image: DecorationImage(
                                      image: AssetImage('assets/user1.png'),
                                    ),
                                  ),
                                ),
                                title: Text(
                                  "dummy text",
                                  style: urbanistFont(
                                    fontsize: 13.sp,
                                    fontweight: FontWeight.w500,
                                    color: AppColors.whiteColor,
                                  ),
                                ),
                                subtitle: Text(
                                  "dummy text",
                                  style: urbanistFont(
                                    fontsize: 12.sp,
                                    fontweight: FontWeight.w400,
                                    color: AppColors.greyWhiteColor,
                                  ),
                                ),
                              );
                            },
                          )
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

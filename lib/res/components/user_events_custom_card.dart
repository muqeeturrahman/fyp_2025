import 'package:Fate/res/app_url/app_url.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/four_square_components/network_image_exception_widget.dart';
import 'package:Fate/res/components/four_square_components/network_image_progress_indicator.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UserEventsCustomCard extends StatefulWidget {
  final bool iscompleted;
  final dynamic data;
  const UserEventsCustomCard({super.key, this.iscompleted = false, this.data});

  @override
  State<UserEventsCustomCard> createState() => _UserEventsCustomCardState();
}

class _UserEventsCustomCardState extends State<UserEventsCustomCard> {
  @override
  Widget build(BuildContext context) {
    widget.data;
    return Container(
      // height: 311.h,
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
          Container(
            margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 6),
            height: 149.h,
            width: 351.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.bordercolor.withOpacity(0.5)),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: widget.data["media"].isEmpty
                  ? Container()
                  : Image.network(
                      AppUrl.imageUrl + widget.data["media"][0]["file"],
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
                        );
                      },
                    ),
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 40.r,
                      height: 40.r,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.kPrimary, width: 1),
                        boxShadow: const [
                          BoxShadow(
                              color: AppColors.kPrimaryShadowColor,
                              blurRadius: 5,
                              spreadRadius: 1)
                        ],
                        image: DecorationImage(
                          fit: BoxFit.fill,
                          image: NetworkImage(
                            AppUrl.imageUrl +
                                widget.data["user"]["profileId"]["profileImage"]
                                    ["file"],
                          ),
                        ),
                      ),
                    ),
                    10.horizontalSpace,
                    Text(
                      widget.data["user"]["role"] == "organization"
                          ? widget.data["user"]["profileId"]["bussinessName"]
                              .toString()
                          : widget.data["user"]["profileId"]["firstName"]
                              .toString(),
                      style: urbanistFont(
                          fontsize: 16, fontweight: FontWeight.w600),
                    ),
                  ],
                ),
                if (widget.iscompleted)
                  Container(
                    width: 100.w,
                    height: 35.h,
                    decoration: BoxDecoration(
                      color: const Color(0xff48C857).withOpacity(0.3),
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(
                        color: Colors.green.shade700,
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Completed',
                          style: urbanistFont(
                            fontsize: 15,
                            fontweight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        )
                      ],
                    ),
                  )
              ],
            ),
          ),
          10.verticalSpace,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              widget.data["title"].toString(),
              style: urbanistFont(fontsize: 16, fontweight: FontWeight.w600),
            ),
          ),
          5.verticalSpace,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              widget.data["description"].toString(),
              style: urbanistFont(fontsize: 12, fontweight: FontWeight.w400),
            ),
          ),
          20.verticalSpace,
        ],
      ),
    );
  }
}

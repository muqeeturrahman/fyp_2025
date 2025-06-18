import 'package:Fate/res/app_url/app_url.dart';
import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/four_square_components/network_image_exception_widget.dart';
import 'package:Fate/res/components/four_square_components/network_image_progress_indicator.dart';
import 'package:Fate/res/components/image_viewer_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class OnGoingCustomCard extends StatefulWidget {
  final bool isverified;
  final bool isheartwhite;
  final dynamic bookingData;

  const OnGoingCustomCard({
    super.key,
    this.isverified = false,
    required this.isheartwhite,
    this.bookingData,
  });

  @override
  State<OnGoingCustomCard> createState() => _OnGoingCustomCardState();
}

class _OnGoingCustomCardState extends State<OnGoingCustomCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 5),
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFF161616),
        borderRadius: BorderRadius.circular(21),
        border: Border.all(color: const Color(0xFF382D00), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                width: 1.sw,
                height: 100,
                margin: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.grey.shade900,
                  borderRadius: BorderRadius.all(
                    Radius.circular(12.r),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: widget.bookingData['media'].isEmpty
                      ? Container()
                      : Image.network(
                          AppUrl.imageUrl +
                              widget.bookingData['media'][0]['file'],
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
                          fit: BoxFit.cover,
                        ),
                ),
              ),
              if (widget.isheartwhite)
                Positioned(
                  top: 15,
                  right: 15,
                  child: Row(
                    children: [
                      widget.bookingData["isFavourite"]
                          ? Image.asset(AssetsImages.redheart)
                          : Image.asset(AssetsImages.whiteheart),
                    ],
                  ),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Stack(
                      children: [
                        GestureDetector(
                          onTap: () {
                            showDialog(
                              context: context,
                              barrierDismissible: true,
                              barrierColor: Colors.black87,
                              useSafeArea: true,
                              builder: (BuildContext context) {
                                return ImageViewerDialog(
                                  imageUrl: AppUrl.imageUrl +
                                      widget.bookingData['user']['profileId']
                                          ['profileImage']['file'],
                                );
                              },
                            );
                          },
                          child: Container(
                            width: 40.r,
                            height: 40.r,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: AppColors.kPrimary, width: 1),
                              boxShadow: const [
                                BoxShadow(
                                  color: AppColors.kPrimaryShadowColor,
                                  blurRadius: 5,
                                  spreadRadius: 1,
                                )
                              ],
                              image: DecorationImage(
                                fit: BoxFit.cover,
                                image: NetworkImage(
                                  AppUrl.imageUrl +
                                      widget.bookingData['user']['profileId']
                                          ['profileImage']['file'],
                                ),
                              ),
                            ),
                          ),
                        ),
                        if (widget.bookingData["user"]["isSubscribed"])
                          Positioned(
                            right: 0,
                            child: Image.asset(
                              'assets/tickicon.png',
                              scale: 0.8,
                            ),
                          ),
                      ],
                    ),
                    10.horizontalSpace,
                    Container(
                      width: 55,
                      height: 40,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        widget.bookingData['user']['profileId']
                            ['bussinessName'],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                        overflow: TextOverflow.fade,
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () {
                    // showModalBottomSheet(
                    //   barrierColor: AppColors.blackColor,
                    //   isScrollControlled: true,
                    //   backgroundColor: Colors.transparent,
                    //   context: context,
                    //   builder: (BuildContext context) {
                    //     return Padding(
                    //       padding: EdgeInsets.only(
                    //         bottom: MediaQuery.of(context).viewInsets.bottom,
                    //       ),
                    //       child: Container(
                    //         width: 1.sw,
                    //         height: 262.h,
                    //         decoration: const BoxDecoration(
                    //           color: AppColors.backgroundColor,
                    //           borderRadius: BorderRadius.only(
                    //             topLeft: Radius.circular(20),
                    //             topRight: Radius.circular(20),
                    //           ),
                    //           border: Border(
                    //             top: BorderSide(
                    //               color: AppColors.bordercolor,
                    //               width: 1,
                    //             ),
                    //           ),
                    //         ),
                    //         child: Column(
                    //           children: [
                    //             Container(
                    //               margin: const EdgeInsets.symmetric(
                    //                   horizontal: 25, vertical: 19),
                    //               child: Row(
                    //                 mainAxisAlignment:
                    //                     MainAxisAlignment.spaceBetween,
                    //                 children: [
                    //                   Text(
                    //                     'Invite Participants',
                    //                     style: urbanistFont(
                    //                         fontsize: 22,
                    //                         fontweight: FontWeight.w600),
                    //                   ),
                    //                   GestureDetector(
                    //                       onTap: () {
                    //                         Get.back();
                    //                       },
                    //                       child: Image.asset(
                    //                           AssetsImages.cancelicon)),
                    //                 ],
                    //               ),
                    //             ),
                    //             Column(
                    //               children: [
                    //                 Container(
                    //                   margin: const EdgeInsets.symmetric(
                    //                       horizontal: 30, vertical: 25),
                    //                   child: Row(
                    //                     children: [
                    //                       Image.asset(
                    //                           AssetsImages.facebookimage),
                    //                       30.horizontalSpace,
                    //                       Image.asset(
                    //                           AssetsImages.whatsappimage),
                    //                       30.horizontalSpace,
                    //                       Image.asset(
                    //                           AssetsImages.messnegerimage),
                    //                       30.horizontalSpace,
                    //                       Image.asset(AssetsImages.emailimage),
                    //                     ],
                    //                   ),
                    //                 )
                    //               ],
                    //             )
                    //           ],
                    //         ),
                    //       ),
                    //     );
                    //   },
                    // );
                  },
                  child: Image.asset('assets/ongoing.png'),
                ),
              ],
            ),
          ),
          Container(
            width: 1.sw,
            height: 50.h,
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Text(
              "${widget.bookingData['activity_type'].toString().capitalize} - ${widget.bookingData['title'].toString().capitalize}",
              style: TextStyle(
                color: Colors.white,
                fontSize: 12.sp,
              ),
              overflow: TextOverflow.fade,
            ),
          ),
          5.verticalSpace,
        ],
      ),
    );
  }
}

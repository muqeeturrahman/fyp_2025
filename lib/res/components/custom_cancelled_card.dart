import 'package:Fate/res/app_url/app_url.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/four_square_components/network_image_exception_widget.dart';
import 'package:Fate/res/components/four_square_components/network_image_progress_indicator.dart';
import 'package:Fate/res/components/image_viewer_dialog.dart';

import 'package:Fate/view/UserFolder/BookingModule/cancelled_booking_screen.dart';

import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/viewModels/controller/users_controllers/booking/booking_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CancelledCustomCard extends StatefulWidget {
  final dynamic data;
  final bool isverified;
  final BookingController bookingController;

  const CancelledCustomCard({
    super.key,
    this.isverified = false,
    this.data,
    required this.bookingController,
  });

  @override
  State<CancelledCustomCard> createState() => _CancelledCustomCardState();
}

class _CancelledCustomCardState extends State<CancelledCustomCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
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
              GestureDetector(
                onTap: () {
                  if (widget.data['media'].isNotEmpty) {
                    showDialog(
                      context: context,
                      barrierDismissible: true,
                      barrierColor: Colors.black87,
                      useSafeArea: true,
                      builder: (BuildContext context) {
                        return ImageViewerDialog(
                          imageUrl:
                              AppUrl.imageUrl + widget.data['media'][0]['file'],
                        );
                      },
                    );
                  }
                },
                child: Container(
                  height: 100,
                  width: 1.sw,
                  margin: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade900,
                    borderRadius: const BorderRadius.all(
                      Radius.circular(12),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: widget.data['media'].isEmpty
                        ? Container()
                        : Image.network(
                            AppUrl.imageUrl + widget.data['media'][0]['file'],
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
              ),
              Positioned(
                top: 15,
                right: 15,
                child: Row(
                  children: [
                    widget.data['isFavourite']
                        ? Image.asset(AssetsImages.redheart)
                        : Image.asset(AssetsImages.whiteheart),
                  ],
                ),
              ),
              if (widget.isverified)
                Positioned(
                  bottom: 15,
                  right: 15,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xFF004CFF),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: const Text(
                      'Verified',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                  widget.data['user']['profileId']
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
                          border:
                              Border.all(color: AppColors.kPrimary, width: 1),
                          boxShadow: const [
                            BoxShadow(
                                color: AppColors.kPrimaryShadowColor,
                                blurRadius: 5,
                                spreadRadius: 1)
                          ],
                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image: NetworkImage(
                              AppUrl.imageUrl +
                                  widget.data['user']['profileId']
                                      ['profileImage']['file'],
                            ),
                          ),
                        ),
                      ),
                    ),
                    if (widget.data["user"]["isVerified"])
                      Positioned(
                        right: 0,
                        child: Image.asset(
                          'assets/tickicon.png',
                          scale: 0.8,
                        ),
                      ),
                  ],
                ),
                7.horizontalSpace,
                Container(
                  width: 110.w,
                  height: 40,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    widget.data['user']['profileId']['bussinessName'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ),
                // Image.asset('assets/ongoing.png'),
              ],
            ),
          ),
          Container(
            width: 1.sw,
            height: 50.h,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              "${widget.data['activity_type'].toString().capitalize} - ${widget.data['title'].toString().capitalize}",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
              ),
              overflow: TextOverflow.fade,
            ),
          ),
          3.verticalSpace,
          AppButton(
            onPress: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CancelledBokingScreen(
                    cancelledbookingdata: widget.data,
                  ),
                ),
              );
            },
            text: 'Cancelled',
            textColor: Colors.white,
            minWidth: 500,
            horizontalMargin: 10,
            backgroundColor: const Color(0xffF14336).withOpacity(0.3),
            verticalMargin: 8,
          ),
          10.verticalSpace,
        ],
      ),
    );
  }
}

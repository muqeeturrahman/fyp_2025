import 'package:Fate/res/app_url/app_url.dart';
import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/four_square_components/network_image_exception_widget.dart';
import 'package:Fate/res/components/four_square_components/network_image_progress_indicator.dart';
import 'package:Fate/res/components/image_viewer_dialog.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/viewModels/controller/users_controllers/vendor_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ProfileScreenOfVendor extends StatefulWidget {
  const ProfileScreenOfVendor({super.key});

  @override
  State<ProfileScreenOfVendor> createState() => _ProfileScreenOfVendorState();
}

class _ProfileScreenOfVendorState extends State<ProfileScreenOfVendor> {
  final vendorController = Get.put(VendorController());

  @override
  Widget build(BuildContext context) {
    vendorController;
    List<String> images = [
      'assets/imageofbox.png',
      'assets/imageofbox.png',
      'assets/imageofbox.png',
      'assets/imageofbox.png',
    ];

    return SafeArea(
        child: Scaffold(
      backgroundColor: AppColors.transparentcolor,
      body: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 15),
          width: 1.sw,
          // color: AppColors.whiteColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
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
                                return Stack(
                                  clipBehavior: Clip.hardEdge,
                                  alignment: Alignment.center,
                                  children: [
                                    Container(
                                      width: 1.sw,
                                      height: 1.sh,
                                      color: Colors.black54,
                                      child: InteractiveViewer(
                                        panAxis: PanAxis.aligned,

                                        // boundaryMargin: EdgeInsets.all(20.0),

                                        minScale: 0.3,
                                        maxScale: 4.0,
                                        child: Image.network(
                                          vendorController
                                              .getProfileImagePath(),
                                        ),
                                      ),
                                    ),
                                    // ;
                                    Positioned(
                                      top: 30.h,
                                      right: 10.w,
                                      child: GestureDetector(
                                        onTap: () {
                                          Get.close(1);
                                        },
                                        child: Icon(
                                          Icons.cancel,
                                          color: Colors.white,
                                          size: 35,
                                          shadows: [
                                            Shadow(
                                              blurRadius: 20,
                                              color: Colors.black54,
                                            )
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                );
                              },
                            );
                          },
                          child: Container(
                            width: 140.r,
                            height: 140.r,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: AppColors.kPrimary, width: 3),
                              boxShadow: const [
                                BoxShadow(
                                  color: AppColors.kPrimaryShadowColor,
                                  blurRadius: 20,
                                  spreadRadius: 1,
                                )
                              ],
                              image: DecorationImage(
                                fit: BoxFit.cover,
                                image: vendorController.getProfileImage(),
                              ),
                            ),
                          ),
                        ),
                        if (vendorController.vendor.value.user!.isSubscribed ??
                            false)
                          Positioned(
                            bottom: 5.h,
                            right: 8.w,
                            child: Image.asset(
                              AssetsImages.verifyVendor,
                            ),
                          ),
                      ],
                    ),
                    23.verticalSpace,
                    Text(
                      vendorController
                          .vendor.value.user!.profileId!.bussinessName
                          .toString(),
                      style: urbanistFont(
                          fontsize: 24, fontweight: FontWeight.w600),
                    ),
                    6.verticalSpace,
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 20.w),
                      alignment: Alignment.center,
                      child: Text(
                        vendorController.vendor.value.user!.profileId!.address
                            .toString(),
                        textAlign: TextAlign.center,
                        style: urbanistFont(
                            fontsize: 16, fontweight: FontWeight.w400),
                      ),
                    ),
                  ],
                ),
              ),
              40.verticalSpace,
              Text(
                'Business Name',
                style: urbanistFont(fontsize: 16, fontweight: FontWeight.w600),
              ),
              6.verticalSpace,
              Text(
                vendorController.vendor.value.user!.profileId!.bussinessName
                    .toString(),
                style: urbanistFont(fontsize: 12, fontweight: FontWeight.w400),
              ),
              16.verticalSpace,
              Text(
                'Business category',
                style: urbanistFont(fontsize: 16, fontweight: FontWeight.w600),
              ),
              6.verticalSpace,
              Text(
                vendorController.vendor.value.user!.profileId!.bussinessCategory
                    .toString(),
                style: urbanistFont(fontsize: 12, fontweight: FontWeight.w400),
              ),
              16.verticalSpace,
              Text(
                'Business description',
                style: urbanistFont(fontsize: 16, fontweight: FontWeight.w600),
              ),
              6.verticalSpace,
              Text(
                vendorController
                    .vendor.value.user!.profileId!.bussinessDescription
                    .toString(),
                style: urbanistFont(fontsize: 12, fontweight: FontWeight.w400),
              ),
              24.verticalSpace,
              SizedBox(
                height: images.isEmpty ? 0 : 90,
                width: 1.sw,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  shrinkWrap: true,
                  itemCount: vendorController
                      .vendor.value.user!.profileId!.portfolio?.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        showDialog(
                          context: context,
                          barrierDismissible: true,
                          barrierColor: Colors.black87,
                          useSafeArea: true,
                          builder: (BuildContext context) {
                            return ImageViewerDialog(
                              imageUrl:
                                  '${AppUrl.imageUrl}${vendorController.vendor.value.user!.profileId!.portfolio![index].file.toString()}',
                            );
                          },
                        );
                      },
                      child: Container(
                        margin: const EdgeInsets.only(top: 5, right: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: Colors.white,
                            width: 1,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            height: 100,
                            width: 80,
                            '${AppUrl.imageUrl}${vendorController.vendor.value.user!.profileId!.portfolio![index].file.toString()}',
                            fit: BoxFit.cover,
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return NetworkImageProgressIndicator(
                                loadingProgress: loadingProgress,
                              );
                            },
                            errorBuilder: (context, exception, stackTrace) {
                              return const NetworkImageExceptionWidget(
                                exceptionWidget: 0.2,
                                iconSize: 20,
                                showRetryText: false,
                              );
                            },
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              60.verticalSpace,
            ],
          ),
        ),
      ),
    ));
  }
}

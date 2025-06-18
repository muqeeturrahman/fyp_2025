import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/services_card.dart';
import 'package:Fate/res/components/shimmer_placeholders/shimmer_service_place_holder.dart';
import 'package:Fate/view/VendorFolder/ServicesModuleOfVendor/services_detail_screen_vendor.dart';
import 'package:Fate/viewModels/controller/users_controllers/vendor_controller.dart';
import 'package:Fate/viewModels/controller/vendor_controller/service/service_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ServicesViewScreen extends StatefulWidget {
  const ServicesViewScreen({super.key});

  @override
  State<ServicesViewScreen> createState() => _ServicesViewScreenState();
}

class _ServicesViewScreenState extends State<ServicesViewScreen> {
  final servicesController = Get.put(ServicesController());
  final vendorController = Get.put(VendorController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.transparentcolor,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Obx(() {
                return !servicesController.loading.value
                    ? servicesController.services.isNotEmpty
                        ? Container(
                            width: 1.sw,
                            padding: EdgeInsets.symmetric(horizontal: 10.w),
                            child: GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: servicesController.services.length,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 0.85.dm,
                                crossAxisSpacing: 5,
                                mainAxisSpacing: 15,
                              ),
                              itemBuilder: (context, index) {
                                return GestureDetector(
                                  onTap: () {
                                    Get.to(() => ServicesDetailVendorScreen(
                                          data: servicesController
                                              .services[index],
                                          serviceController: servicesController,
                                          vendor: vendorController
                                              .vendor.value.user!,
                                              index: index,
                                        ));
                                  },
                                  child: ServiceCard(
                                    showrecommended: false,
                                    data: servicesController.services[index],
                                    user: vendorController.vendor.value.user!,
                                  ),
                                );
                              },
                            ),
                          )
                        : SizedBox(
                            height: 1.sh,
                            child: const Center(
                              child: Text(
                                "No Data Found",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          )
                    : Container(
                        width: 1.sw,
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        child: GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: 6,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.85.dm,
                            crossAxisSpacing: 0,
                            mainAxisSpacing: 0,
                          ),
                          itemBuilder: (context, index) {
                            return const ShimmerServicePlaceHolder(
                              isShowRecommendedTag: false,
                            );
                          },
                        ),
                      );
              }),
              50.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}

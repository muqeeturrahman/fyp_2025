import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/bdwidget2.dart';
import 'package:Fate/res/components/home_custom_card.dart';
import 'package:Fate/res/components/shimmer_placeholders/shimmer_service_place_holder.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/view/UserFolder/Dashboard/card_detail_screen.dart';
import 'package:Fate/viewModels/controller/users_controllers/home/user_home_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class FavouriteListScreen extends StatefulWidget {
  const FavouriteListScreen({super.key});

  @override
  State<FavouriteListScreen> createState() => _FavouriteListScreenState();
}

class _FavouriteListScreenState extends State<FavouriteListScreen> {
  final homeController = Get.put(UserHomeController());

  @override
  void initState() {
    homeController.pagingController = PagingController(firstPageKey: 1);
    homeController.pagingController.addPageRequestListener((pageKey) {
      homeController.fetchFavoritePaginateData(pageKey);
    });
    // homeController.getAllMyFavoriteServices(1, 10);
    super.initState();
  }

  @override
  void dispose() {
    homeController.pagingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BgWidget2(
      children: SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.transparentcolor,
          appBar: AppBar(
            backgroundColor: AppColors.transparentcolor,
            centerTitle: true,
            leading: GestureDetector(
                onTap: () {
                  Get.close(1);
                },
                child: Image.asset(AssetsImages.backbutton)),
            title: Text(
              'Favorites',
              style: urbanistFont(fontsize: 24, fontweight: FontWeight.w600),
            ),
          ),
          body: GetBuilder<UserHomeController>(builder: (controller) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: PagedGridView<int, dynamic>(
                scrollDirection: Axis.vertical,
                shrinkWrap: true,
                pagingController: controller.pagingController,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisSpacing: 15,
                  crossAxisCount:
                      2, // Adjust this to change the number of columns
                  childAspectRatio:
                      3 / 4, // Adjust the aspect ratio of the grid items
                ),
                builderDelegate: PagedChildBuilderDelegate<dynamic>(
                  noItemsFoundIndicatorBuilder: (context) {
                    return Container(
                      height: 0.85.sh,
                      width: 1.sw,
                      alignment: Alignment.center,
                      child: const Text(
                        "No Data Found",
                        style: TextStyle(color: Colors.white),
                      ),
                    );
                  },
                  newPageProgressIndicatorBuilder: (context) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: Colors.amber,
                      ),
                    );
                  },
                  firstPageProgressIndicatorBuilder: (context) {
                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: 6,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.8.dm,
                        crossAxisSpacing: 0,
                        mainAxisSpacing: 0,
                      ),
                      itemBuilder: (context, index) {
                        return const ShimmerServicePlaceHolder();
                      },
                    );
                  },
                  animateTransitions: true,
                  itemBuilder: (context, item, index) => GestureDetector(
                    onTap: () {
                      Get.to(() => CardDetailScreen(
                            controller: homeController,
                            serviceData: item["serviceid"],
                            index: index,
                          ));
                    },
                    child: CustomActivityCard(
                      isverified: true,
                      showrecommended:
                          item["serviceid"]["recommended"] ?? false,
                      serviceData: item["serviceid"],
                      isliked: item["serviceid"]["isFavourite"],
                      likeTap: () {
                        controller.removeFav(index, item["serviceid"]["_id"]);
                      },
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}


// child: Obx(() {
            //   return !homeController.favLoading.value
            //       ? homeController.favServices.isNotEmpty
            //           ? GridView.builder(
            //               shrinkWrap: true,
            //               physics: const NeverScrollableScrollPhysics(),
            //               itemCount: homeController.favServices.length,
            //               gridDelegate:
            //                   SliverGridDelegateWithFixedCrossAxisCount(
            //                 crossAxisCount: 2,
            //                 childAspectRatio: 0.8.dm,
            //                 crossAxisSpacing: 15,
            //                 mainAxisSpacing: 15,
            //               ),
            //               itemBuilder: (context, index) {
            //                 return GestureDetector(
            //                   onTap: () {
            //                     Get.to(() => CardDetailScreen(
            //                           controller: homeController,
            //                           serviceData:
            //                               homeController.favServices[index],
            //                           index: index,
            //                         ));
            //                   },
            //                   child: CustomActivityCard(
            //                     isverified: true,
            //                     showrecommended:
            //                         homeController.favServices[index]
            //                                     ["recommended"] ==
            //                                 null
            //                             ? false
            //                             : true,
            //                     serviceData:
            //                         homeController.favServices[index],
            //                   ),
            //                 );
            //               },
            //             )
            //           : Container(
            //               height: 50,
            //               width: 1.sw,
            //               // color: Colors.amber,
            //               alignment: Alignment.center,
            //               child: const Text(
            //                 "No Services Found",
            //                 style: TextStyle(color: Colors.white),
            //               ),
            //             )
            //       : GridView.builder(
            //           shrinkWrap: true,
            //           physics: const NeverScrollableScrollPhysics(),
            //           itemCount: 6,
            //           gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            //             crossAxisCount: 2,
            //             childAspectRatio: 0.8.dm,
            //             crossAxisSpacing: 0,
            //             mainAxisSpacing: 0,
            //           ),
            //           itemBuilder: (context, index) {
            //             return const ShimmerServicePlaceHolder();
            //           },
            //         );
            // }),
            // ),
          
          
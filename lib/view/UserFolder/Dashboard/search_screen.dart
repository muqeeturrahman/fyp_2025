import 'package:Fate/res/components/app_input.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/res/components/home_custom_card.dart';
import 'package:Fate/res/components/shimmer_placeholders/shimmer_service_place_holder.dart';

import 'package:Fate/utils/fonts.dart';
import 'package:Fate/view/UserFolder/Dashboard/card_detail_screen.dart';
import 'package:Fate/view/UserFolder/Dashboard/filter_screen.dart';
import 'package:Fate/viewModels/controller/users_controllers/home/user_home_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SearchScreen extends StatefulWidget {
  final UserHomeController controller;
  const SearchScreen({super.key, required this.controller});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  @override
  void initState() {
    widget.controller.searchServices();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BgWidget(
      children: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            leading: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Image.asset('assets/backbutton.png')),
            title: Padding(
              padding: const EdgeInsets.only(top: 10),
              child: AppInput(
                placeHolder: "Search activities",
                verticalPadding: 0,
                horizontalMargin: 0,
                controller: widget.controller.serachEditingController.value,
                postfixIcon: GestureDetector(
                  onTap: () {
                    widget.controller.searchServices();
                  },
                  child: Image.asset(
                    'assets/search.png',
                    color: Colors.white,
                  ),
                ),
                borderColor: Colors.white,
              ),
            ),
            actions: [
              GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => FilterScreen(
                          controller: widget.controller,
                        ),
                      ),
                    );
                  },
                  child: Image.asset('assets/filter icon.png'))
            ],
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              30.verticalSpace,
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                child: Obx(() {
                  return Text(
                    widget.controller.searchLoading.value
                        ? 'Searching... '
                        : 'Search Result - ${widget.controller.searchedServices.length} Found',
                    style:
                        urbanistFont(fontsize: 18, fontweight: FontWeight.w600),
                  );
                }),
              ),
              10.verticalSpace,
              Expanded(
                child: Obx(() {
                  return !widget.controller.searchLoading.value
                      ? widget.controller.searchedServices.isNotEmpty
                          ? Container(
                              width: 1.sw,
                              padding: EdgeInsets.symmetric(horizontal: 10.w),
                              child: GridView.builder(
                                // physics: const NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemCount:
                                    widget.controller.searchedServices.length,
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  childAspectRatio: 0.85.dm,
                                  crossAxisSpacing: 0,
                                  mainAxisSpacing: 15,
                                ),
                                itemBuilder: (context, index) {
                                  return GestureDetector(
                                    onTap: () {
                                      Get.to(() => CardDetailScreen(
                                            serviceData: widget.controller
                                                .searchedServices[index],
                                            controller: widget.controller,
                                            index: index,
                                          ));
                                    },
                                    child: CustomActivityCard(
                                      isverified: true,
                                      serviceData: widget
                                          .controller.searchedServices[index],
                                    ),
                                  );
                                },
                              ),
                            )
                          : const Center(
                              child: Text(
                                "No Data Found",
                                style: TextStyle(color: Colors.white),
                              ),
                            )
                      : Container(
                          width: 1.sw,
                          padding: EdgeInsets.symmetric(horizontal: 10.w),
                          child: GridView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: 6,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 0.85.dm,
                              crossAxisSpacing: 0,
                              mainAxisSpacing: 0,
                            ),
                            itemBuilder: (context, index) {
                              return const ShimmerServicePlaceHolder();
                            },
                          ),
                        );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

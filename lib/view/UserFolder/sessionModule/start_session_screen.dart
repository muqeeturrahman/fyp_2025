import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/bdwidget2.dart';
import 'package:Fate/res/components/chat_premium_dialog.dart';
import 'package:Fate/res/components/home_custom_card.dart';
import 'package:Fate/res/components/shimmer_placeholders/shimmer_service_place_holder.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/view/UserFolder/Dashboard/session_recommendation_detail_screen.dart';
import 'package:Fate/view/UserFolder/sessionModule/chat_screen.dart';
import 'package:Fate/view/UserFolder/sessionModule/session_detail_card_screen.dart';
import 'package:Fate/viewModels/controller/users_controllers/seassion/session_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class StartSessionScreen extends StatefulWidget {
  final SessionController sessionController;
  const StartSessionScreen({required this.sessionController, super.key});

  @override
  State<StartSessionScreen> createState() => _StartSessionScreenState();
}

class _StartSessionScreenState extends State<StartSessionScreen> {
  bool _showrecommendation = false;

  @override
  void initState() {
    widget.sessionController.getSessionReCommendationBySessionId();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: Colors.amber,
      onRefresh: () async {
        widget.sessionController.getSessionReCommendationBySessionId();
      },
      child: BgWidget2(
        children: SafeArea(
          child: Scaffold(
            backgroundColor: AppColors.transparentcolor,
            appBar: AppBar(
              centerTitle: true,
              backgroundColor: AppColors.transparentcolor,
              leading: GestureDetector(
                  onTap: () {
                    Get.close(1);
                  },
                  child: Image.asset(AssetsImages.backbutton)),
              title: const Text(
                'Vibes Choose By\nParticipants',
                textAlign: TextAlign.center,
              ),
              actions: [
                GestureDetector(
                    onTap: () {}, child: Image.asset(AssetsImages.sessionicon))
              ],
            ),
            body: ListView(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              children: [
                10.verticalSpace,
                Obx(() {
                  return !widget
                          .sessionController.sessionRecommendationLoading.value
                      ? GridView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: widget.sessionController.services.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.8.dm,
                            crossAxisSpacing: 15,
                            mainAxisSpacing: 15,
                          ),
                          itemBuilder: (context, index) {
                            return GestureDetector(
                                onTap: () {
                                  Get.to(
                                    () => SessionRecommendationDetailScreen(
                                      controller: widget.sessionController,
                                      serviceData: widget
                                          .sessionController.services[index],
                                      index: index,
                                    ),
                                  );
                                },
                                child: CustomActivityCard(
                                  isverified: true,
                                  showrecommended: true,
                                  isliked: widget.sessionController
                                      .services[index]["isFavourite"],
                                  serviceData:
                                      widget.sessionController.services[index],
                                ));
                          },
                        )
                      : SizedBox(
                          height: 480,
                          child: GridView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: 4,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 0.8.dm,
                              crossAxisSpacing: 0,
                              mainAxisSpacing: 0,
                            ),
                            itemBuilder: (context, index) {
                              return const ShimmerServicePlaceHolder();
                            },
                          ),
                        );
                }),
                10.verticalSpace,
                if (_showrecommendation) ...[
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 15),
                    child: Text(
                      'Four Square Recommendation',
                      style: urbanistFont(
                          fontsize: 18, fontweight: FontWeight.w600),
                    ),
                  ),
                  SizedBox(
                    height: 480.h,
                    child: GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: 4,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.85,
                        crossAxisSpacing: 0,
                        mainAxisSpacing: 0,
                      ),
                      itemBuilder: (context, index) {
                        return GestureDetector(
                            onTap: () {
                              Get.to(() => const SessionDetailScreen());
                            },
                            child: const CustomActivityCard(
                                isliked: true, isverified: false));
                      },
                    ),
                  ),
                ],
              ],
            ),
            bottomNavigationBar: Container(
              color: Colors.transparent,
              height: _showrecommendation ? 90 : 150,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 15),
                child: Column(
                  children: [
                    _showrecommendation
                        ? Container()
                        : AppButton(
                            onPress: () {
                              setState(() {
                                _showrecommendation = !_showrecommendation;
                              });
                            },
                            text: 'Get More Recommendation',
                            textColor: AppColors.whiteColor,
                            borderColor: AppColors.whiteColor,
                            backgroundColor: AppColors.blackColor,
                          ),
                    20.verticalSpace,
                    AppButton(
                      onPress: () {
                        showDialog(
                            barrierColor: Colors.black,
                            context: context,
                            builder: (BuildContext context) {
                              return ChatPremiumDialog(
                                text1: 'Chat For Premium Members',
                                text2:
                                    'Buy premium chat to communicate\nwith members',
                                textofbutton: 'Buy Now',
                                onpress: () {
                                  Get.close(1);
                                  Get.to(() => ChatScreen(
                                        sessionController:
                                            widget.sessionController,
                                      ));
                                },
                              );
                            });
                      },
                      text: 'Chat With Fate Friend',
                      textColor: AppColors.blackColor,
                      backgroundColor: Colors.amber,
                      verticalMargin: 15,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

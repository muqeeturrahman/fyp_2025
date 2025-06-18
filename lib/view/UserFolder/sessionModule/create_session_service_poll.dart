import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/app_input.dart';
import 'package:Fate/res/components/bdwidget2.dart';
import 'package:Fate/res/components/home_custom_card.dart';
import 'package:Fate/res/components/shimmer_placeholders/shimmer_service_place_holder.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/viewModels/controller/users_controllers/seassion/session_controller.dart';
import 'package:Fate/viewModels/controller/users_controllers/seassion/session_message/session_message_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CreateSessionServicePollScreen extends StatefulWidget {
  final SessionController sessionController;
  final SessionMessageController sessionMessageController;
  const CreateSessionServicePollScreen(
      {required this.sessionController,
      required this.sessionMessageController,
      super.key});

  @override
  State<CreateSessionServicePollScreen> createState() =>
      _CreateSessionServicePollScreenState();
}

class _CreateSessionServicePollScreenState
    extends State<CreateSessionServicePollScreen> {
  final _formKey = GlobalKey<FormState>();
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
                'Create Poll',
                textAlign: TextAlign.center,
              ),
            ),
            body: ListView(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              children: [
                10.verticalSpace,
                Form(
                  key: _formKey,
                  child: AppInput(
                    controller: widget
                        .sessionMessageController.messageEditingController,
                    placeHolder: "Description",
                    horizontalMargin: 0,
                    verticalPadding: 15,
                    validator: (value) {
                      if (value == "") {
                        return "* Required";
                      } else {
                        return null;
                      }
                    },
                  ),
                ),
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
                                widget.sessionController.addServiceIdInPoll(
                                    widget.sessionController.services[index]
                                        ["_id"]);
                              },
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  CustomActivityCard(
                                    isverified: true,
                                    showrecommended: true,
                                    isliked: widget.sessionController
                                        .services[index]["isFavourite"],
                                    serviceData: widget
                                        .sessionController.services[index],
                                  ),
                                  Obx(() {
                                    return Positioned(
                                      right: 5,
                                      top: 2,
                                      child: widget.sessionController
                                              .isAddedToPoll(widget
                                                  .sessionController
                                                  .services[index]["_id"])
                                          ? Icon(
                                              size: 30,
                                              Icons.check_circle,
                                              color: Colors.amber,
                                            )
                                          : Container(),
                                    );
                                  })
                                ],
                              ),
                            );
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
              ],
            ),
            bottomNavigationBar: Container(
              color: Colors.transparent,
              height: 80,
              alignment: Alignment.center,
              child: Obx(() {
                return AppButton(
                  onPress: () {
                    if (_formKey.currentState!.validate()) {
                      if (widget.sessionController.pollServiceIds.length >= 2) {
                        widget.sessionMessageController.createPollMessage(
                            widget.sessionController.pollServiceIds);
                      } else {
                        Utils.snackBar(
                            "Poll", "Please select at least two services");
                      }
                    }
                  },
                  text: 'Create Poll',
                  textColor: AppColors.blackColor,
                  backgroundColor: Colors.amber,
                  verticalMargin: 10,
                  buttonLoader:
                      widget.sessionMessageController.createPollLoading.value,
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

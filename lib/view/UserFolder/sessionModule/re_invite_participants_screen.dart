import 'package:Fate/res/app_url/app_url.dart';
import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/app_input.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/res/components/custom_list_tile.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/view/UserFolder/search_user/search_user_controller.dart';
import 'package:Fate/viewModels/controller/users_controllers/seassion/session_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ReInviteParticipantsScreen extends StatefulWidget {
  final String page;
  final SessionController sessionController;
  const ReInviteParticipantsScreen(
      {super.key, required this.page, required this.sessionController});

  @override
  State<ReInviteParticipantsScreen> createState() =>
      _ReInviteParticipantsScreenState();
}

class _ReInviteParticipantsScreenState
    extends State<ReInviteParticipantsScreen> {
  final searchUserController = Get.put(SearchUserController());
  @override
  Widget build(BuildContext context) {
    return BgWidget(
      children: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: Colors.transparent,
            title: Text(
              'Invite Participants',
              style: urbanistFont(
                fontsize: 24,
                fontweight: FontWeight.w400,
                color: Colors.white,
              ),
            ),
            leading: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Image.asset('assets/backbutton.png'),
            ),
          ),
          body: Container(
            // color: Colors.red,
            // height: 1.sh,
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      AppInput(
                        placeHolder: 'Search participants',
                        postfixIcon: Image.asset('assets/search.png'),
                        inputWidth: 250,
                        verticalPadding: 0,
                        horizontalMargin: 0,
                        controller:
                            searchUserController.searchUserTexEditing.value,
                        onEnventSumbit: (value) {
                          searchUserController.searchUserByUserName();
                        },
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: AppButton(
                          text: 'Invite',
                          textColor: Colors.black,
                          minWidth: 100,
                          backgroundColor: Colors.amber,
                          verticalMargin: 12,
                          horizontalMargin: 0,
                          onPress: () {
                            showModalBottomSheet(
                              barrierColor: AppColors.blackColor,
                              isScrollControlled: true,
                              backgroundColor: Colors.transparent,
                              context: context,
                              builder: (BuildContext context) {
                                return Padding(
                                  padding: EdgeInsets.only(
                                    bottom: MediaQuery.of(context)
                                        .viewInsets
                                        .bottom,
                                  ),
                                  child: Container(
                                    width: 1.sw,
                                    height: 262.h,
                                    decoration: const BoxDecoration(
                                      color: AppColors.backgroundColor,
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(20),
                                        topRight: Radius.circular(20),
                                      ),
                                      border: Border(
                                        top: BorderSide(
                                          color: AppColors.bordercolor,
                                          width: 1,
                                        ),
                                      ),
                                    ),
                                    child: Column(
                                      children: [
                                        Container(
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 25, vertical: 19),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                'Invite Participants',
                                                style: urbanistFont(
                                                    fontsize: 22,
                                                    fontweight:
                                                        FontWeight.w600),
                                              ),
                                              GestureDetector(
                                                  onTap: () {
                                                    Get.back();
                                                  },
                                                  child: Image.asset(
                                                      AssetsImages.cancelicon)),
                                            ],
                                          ),
                                        ),
                                        Column(
                                          children: [
                                            Container(
                                              margin:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 30,
                                                      vertical: 25),
                                              child: Row(
                                                children: [
                                                  Image.asset(AssetsImages
                                                      .facebookimage),
                                                  30.horizontalSpace,
                                                  Image.asset(AssetsImages
                                                      .whatsappimage),
                                                  30.horizontalSpace,
                                                  Image.asset(AssetsImages
                                                      .messnegerimage),
                                                  30.horizontalSpace,
                                                  Image.asset(
                                                      AssetsImages.emailimage),
                                                ],
                                              ),
                                            )
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      )
                    ],
                  ),
                  Obx(() {
                    return searchUserController.loading.value
                        ? Skeletonizer(
                            enabled: searchUserController.loading.value,
                            effect: ShimmerEffect(
                              highlightColor: Colors.white,
                              baseColor: Colors.grey.shade700,
                            ),
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: 7,
                              itemBuilder: (context, index) {
                                return CustomListTile(
                                  image: AssetsImages.authBG,
                                  name: "Mr. jack beck",
                                  backgroundcolor: Colors.amber,
                                  textcolor: AppColors.blackColor,
                                  textStyle: urbanistFont(
                                      fontsize: 18,
                                      fontweight: FontWeight.w500),
                                  text: 'Invite',
                                  isjoined: false,
                                  onTap: () {},
                                );
                              },
                            ),
                          )
                        : GetBuilder<SearchUserController>(
                            builder: (controller) {
                            return SizedBox(
                              height: 0.64.sh,
                              // color: Colors.amber,
                              child: ListView.builder(
                                shrinkWrap: true,
                                itemCount:
                                    controller.searchUser.value.auth?.length,
                                itemBuilder: (context, index) {
                                  return CustomListTile(
                                    image: AppUrl.imageUrl +
                                        controller.searchUser.value.auth![index]
                                            .profileId!.profileImage!.file
                                            .toString(),
                                    name:
                                        "${controller.searchUser.value.auth![index].profileId!.firstName} ${controller.searchUser.value.auth![index].profileId!.lastName}",
                                    backgroundcolor: Colors.amber,
                                    textcolor: AppColors.blackColor,
                                    textStyle: urbanistFont(
                                        fontsize: 18,
                                        fontweight: FontWeight.w500),
                                    text: 'Invite',
                                    loading: controller
                                        .searchUser.value.auth![index].loading,
                                    isjoined: controller.searchUser.value
                                        .auth![index].isInvited!,
                                    onTap: () {
                                      controller.addOrRemoveUserIdToInvite(
                                          controller.searchUser.value
                                              .auth![index].sId!,
                                          index);
                                    },
                                  );
                                },
                              ),
                            );
                          });
                  }),
                ],
              ),
            ),
          ),
          bottomNavigationBar: Obx(() {
            return widget.page != 'Participantscreen'
                ? Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 20, horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: AppButton(
                            onPress: () {
                              // widget.sessionController.createSession(
                              //     context, searchUserController.invitedUsersId);
                            },
                            text: "Skip",
                            backgroundColor: Colors.transparent,
                            textColor: Colors.white,
                            borderColor: Colors.white,
                            minWidth: 150,
                            horizontalMargin: 0,
                            verticalMargin: 20,
                            buttonLoader:
                                widget.sessionController.loading.value,
                          ),
                        ),
                        10.horizontalSpace,
                        Expanded(
                          child: AppButton(
                            onPress: () {
                              // widget.sessionController.createSession(
                              //     context, searchUserController.invitedUsersId);
                            },
                            text: "Next",
                            backgroundColor: Colors.amber,
                            textColor: Colors.black,
                            minWidth: 150,
                            horizontalMargin: 0,
                            verticalMargin: 20,
                            buttonLoader:
                                widget.sessionController.loading.value,
                          ),
                        )
                      ],
                    ),
                  )
                : searchUserController.invitedUsersId.isNotEmpty
                    ? AppButton(
                        onPress: () {
                          searchUserController.inviteUserInSession(
                            widget.sessionController.selectedSessionID
                                .toString(),
                          );
                        },
                        text: "Send Invitation",
                        backgroundColor: Colors.amber,
                        textColor: Colors.black,
                        minWidth: 0.5.sw,
                        horizontalMargin: 20,
                        verticalMargin: 10,
                        buttonLoader: searchUserController.inviteLoading.value,
                      )
                    : Container(
                        height: 80.h,
                      );
          })),
    );
  }
}

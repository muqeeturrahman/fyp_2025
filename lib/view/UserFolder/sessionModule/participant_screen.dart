import 'package:Fate/models/session/session_details_module.dart';
import 'package:Fate/res/app_url/app_url.dart';
import 'package:Fate/res/assets/assets_icons.dart';
import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/res/components/custom_list_tile.dart';
import 'package:Fate/utils/app_keys.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/view/UserFolder/sessionModule/re_invite_participants_screen.dart';
import 'package:Fate/viewModels/controller/users_controllers/seassion/session_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class ParticipantScreen extends StatefulWidget {
  final SessionController sessionController;
  final String page;
  final String userRole;
  const ParticipantScreen(
      {super.key,
      required this.sessionController,
      required this.page,
      required this.userRole});

  @override
  State<ParticipantScreen> createState() => _ParticipantScreenState();
}

class _ParticipantScreenState extends State<ParticipantScreen> {
  @override
  Widget build(BuildContext context) {
    return BgWidget(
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
            child: Image.asset(AssetsImages.backbutton),
          ),
          title: Text(
            'Participant',
            style: urbanistFont(fontsize: 24, fontweight: FontWeight.w400),
          ),
          actions: [
            widget.page == AppKeys.mySessionPage
                ? widget.sessionController.sessionStatus.value == "completed"
                    ? SizedBox.shrink()
                    : GestureDetector(
                        onTap: () {
                          Get.to(() => ReInviteParticipantsScreen(
                                sessionController: widget.sessionController,
                                page: 'Participantscreen',
                              ));

                          /// will open soon
                        },
                        child: SvgPicture.asset(
                          AssetsIcons.addSvg,
                          height: 35,
                        ))
                : SizedBox.shrink(),
            10.horizontalSpace,
          ],
        ),
        body: Column(
          children: [
            Obx(() {
              return Row(
                children: [
                  AppButton(
                    onPress: () {
                      widget.sessionController.participantTapIndex.value = 0;
                    },
                    text: 'All',
                    minWidth: 0,
                    verticalMargin: 10,
                    textColor:
                        widget.sessionController.participantTapIndex.value == 0
                            ? AppColors.blackColor
                            : AppColors.whiteColor,
                    backgroundColor:
                        widget.sessionController.participantTapIndex.value == 0
                            ? Colors.amber
                            : AppColors.backgroundColor,
                  ),
                  AppButton(
                    onPress: () {
                      widget.sessionController.participantTapIndex.value = 1;
                    },
                    text: 'Joined',
                    minWidth: 80,
                    verticalMargin: 10,
                    horizontalMargin: 0,
                    textColor:
                        widget.sessionController.participantTapIndex.value == 1
                            ? AppColors.blackColor
                            : AppColors.whiteColor,
                    backgroundColor:
                        widget.sessionController.participantTapIndex.value == 1
                            ? Colors.amber
                            : AppColors.backgroundColor,
                  ),
                  AppButton(
                    onPress: () {
                      widget.sessionController.participantTapIndex.value = 2;
                    },
                    text: 'Awaiting',
                    minWidth: 80,
                    verticalMargin: 10,
                    horizontalMargin: 10,
                    textColor:
                        widget.sessionController.participantTapIndex.value == 2
                            ? AppColors.blackColor
                            : AppColors.whiteColor,
                    backgroundColor:
                        widget.sessionController.participantTapIndex.value == 2
                            ? Colors.amber
                            : AppColors.backgroundColor,
                  ),
                ],
              );
            }),
            32.verticalSpace,
            Obx(() {
              if (widget.sessionController.participantTapIndex.value == 0) {
                return ListView.builder(
                  shrinkWrap: true,
                  itemCount: widget
                      .sessionController.mySessionDetails.value.users!.length,
                  itemBuilder: (context, index) {
                    return Obx(() {
                      return CustomListTile(
                        image: AppUrl.imageUrl +
                            widget.sessionController.mySessionDetails.value
                                .users![index].profileId!.profileImage!.file!,
                        name:
                            "${widget.sessionController.mySessionDetails.value.users![index].profileId!.firstName} ${widget.sessionController.mySessionDetails.value.users![index].profileId!.lastName}",
                        backgroundcolor: Colors.amber,
                        textcolor: AppColors.blackColor,
                        textStyle: urbanistFont(
                            fontsize: 18, fontweight: FontWeight.w500),
                        text:  'Remove',
                        isjoined: false,
                        loading: widget.sessionController.mySessionDetails.value
                            .users![index].isLoading.value,
                        onTap: () {
                          widget.sessionController.removeUserFromSession(
                              widget.sessionController.mySessionDetails.value
                                  .users![index].sId
                                  .toString(),
                              index);
                        },
                        hideActionButton: widget.sessionController
                            .shouldShowActionButton(
                                widget.userRole,
                                widget.sessionController.mySessionDetails.value
                                    .users![index]),
                        // widget.userRole == 'host'
                        //     ? widget.sessionController.mySessionDetails.value
                        //                 .users![index].role ==
                        //             "host"
                        //         ? true
                        //         : false
                        //     : true,
                      );
                    });
                  },
                );
              } else if (widget.sessionController.participantTapIndex.value ==
                  1) {
                List<Users> joinedUser = widget
                    .sessionController.mySessionDetails.value.users!
                    .where((element) => element.status == "Joined")
                    .toList();
                return ListView.builder(
                  shrinkWrap: true,
                  itemCount: joinedUser.length,
                  itemBuilder: (context, index) {
                    return CustomListTile(
                      image: AppUrl.imageUrl +
                          joinedUser[index].profileId!.profileImage!.file!,
                      name:
                          "${joinedUser[index].profileId!.firstName} ${joinedUser[index].profileId!.lastName}",
                      backgroundcolor: Colors.amber,
                      textcolor: AppColors.blackColor,
                      textStyle: urbanistFont(
                          fontsize: 18, fontweight: FontWeight.w500),
                      text: 'Remove',
                      isjoined: false,
                      onTap: () {
                        widget.sessionController.removeUserFromSession(
                            widget.sessionController.mySessionDetails.value
                                .users![index].sId
                                .toString(),
                            index);
                      },
                      hideActionButton: widget.sessionController
                          .shouldShowActionButton(
                              widget.userRole,
                              widget.sessionController.mySessionDetails.value
                                  .users![index]),
                      // widget.sessionController.mySessionDetails.value.users![index].role ==
                      //         "host"
                      //     ? true
                      //     : false,
                    );
                  },
                );
              } else {
                List<Users> awaitingUser = widget
                    .sessionController.mySessionDetails.value.users!
                    .where((element) => element.status == "awaiting")
                    .toList();
                return ListView.builder(
                  shrinkWrap: true,
                  itemCount: awaitingUser.length,
                  itemBuilder: (context, index) {
                    return CustomListTile(
                      image: AppUrl.imageUrl +
                          awaitingUser[index].profileId!.profileImage!.file!,
                      name:
                          "${awaitingUser[index].profileId!.firstName} ${awaitingUser[index].profileId!.lastName}",
                      backgroundcolor: Colors.amber,
                      textcolor: AppColors.blackColor,
                      textStyle: urbanistFont(
                          fontsize: 18, fontweight: FontWeight.w500),
                      text: 'Remove',
                      isjoined: false,
                      onTap: () {
                        widget.sessionController.removeUserFromSession(
                            widget.sessionController.mySessionDetails.value
                                .users![index].sId
                                .toString(),
                            index);
                      },
                      hideActionButton: widget.sessionController
                                  .mySessionDetails.value.users![index].role ==
                              "host"
                          ? true
                          : false,
                    );
                  },
                );
              }
            })
          ],
        ),
      )),
    );
  }
}

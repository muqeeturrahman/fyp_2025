import 'package:Fate/res/app_url/app_url.dart';
import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/res/components/participant_list_tile.dart';
import 'package:Fate/res/components/session/build_bottom_button.dart';
import 'package:Fate/res/components/session/build_session_action_button.dart';
import 'package:Fate/res/components/session/session_details_skeleton.dart';
import 'package:Fate/utils/app_keys.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/view/UserFolder/sessionModule/participant_screen.dart';
import 'package:Fate/viewModels/controller/users_controllers/seassion/session_controller.dart';
import 'package:Fate/viewModels/controller/users_controllers/session_socket_controller/session_socket_controller.dart';
import 'package:Fate/viewModels/controller/users_controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

class FriendsGetTogetherScreen extends StatefulWidget {
  final String page;
  final SessionController sessionController;
  const FriendsGetTogetherScreen(
      {super.key, required this.page, required this.sessionController});

  @override
  State<FriendsGetTogetherScreen> createState() =>
      _FriendsGetTogetherScreenState();
}

class _FriendsGetTogetherScreenState extends State<FriendsGetTogetherScreen> {
  late SessionSocketController sessionSocketController;
  final UserController userController = Get.put(UserController());

  @override
  void initState() {
    sessionSocketController = Get.put(
        SessionSocketController(sessionController: widget.sessionController));
    widget.sessionController.getMySessionDetailsByID();

    super.initState();
  }

  @override
  void dispose() {
    sessionSocketController.diposeSocket();
    super.dispose();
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
              child: Image.asset(AssetsImages.backbutton),
            ),
            actions: [
              Obx(() {
                return widget.sessionController.detailLoading.value
                    ? SizedBox.shrink()
                    : widget.sessionController.sessionStatus.value ==
                            "completed"
                        ? Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: 10.h, horizontal: 5.w),
                            child: Container(
                              width: 100.w,
                              height: 35.h,
                              decoration: BoxDecoration(
                                color: const Color(0xff48C857).withOpacity(0.3),
                                borderRadius: BorderRadius.circular(100),
                                border: Border.all(
                                  color: Colors.green.shade700,
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Completed',
                                    style: urbanistFont(
                                      fontsize: 14.sp,
                                      fontweight: FontWeight.w500,
                                      color: Colors.white,
                                    ),
                                  )
                                ],
                              ),
                            ),
                          )
                        : Row(
                            children: [
                              AnimatedRotation(
                                turns: widget.sessionController.angle.value /
                                    (2 * 3.14),
                                duration: const Duration(milliseconds: 300),
                                child: GestureDetector(
                                  onTap: () {
                                    widget.sessionController.rotateImage();
                                  },
                                  child: Container(
                                    margin: const EdgeInsets.symmetric(
                                        horizontal: 15),
                                    width: 25,
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.amber,
                                    ),
                                    child: Image.asset(
                                      'assets/threedotsicon.png',
                                      scale: 1.5,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
              }),
            ],
          ),
          body: Stack(
            children: [
              SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        'Friends Gettogether',
                        style: urbanistFont(
                          fontsize: 24,
                          fontweight: FontWeight.w600,
                          color: Colors.amber,
                        ),
                      ),
                    ),
                    SizedBox.shrink(),
                    24.verticalSpace,
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.backgroundColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 20),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Participants',
                                  style: urbanistFont(
                                    fontsize: 18,
                                    fontweight: FontWeight.w500,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    final isHost = widget.sessionController
                                        .mySessionDetails.value.users!
                                        .where((user) =>
                                            user.sId ==
                                                userController
                                                    .user.value.user?.sId &&
                                            user.role == 'host');

                                    widget.sessionController.detailLoading.value
                                        ? debugPrint("")
                                        : Get.to(
                                            () => ParticipantScreen(
                                              userRole: isHost.isEmpty
                                                  ? 'user'
                                                  : 'host',
                                              page: widget.page,
                                              sessionController:
                                                  widget.sessionController,
                                            ),
                                          );
                                  },
                                  child: Text(
                                    'View All',
                                    style: urbanistFont(
                                      fontsize: 12,
                                      fontweight: FontWeight.w600,
                                      color: Colors.amber,
                                      decoration: TextDecoration.underline,
                                      decorationcolor: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          10.verticalSpace,
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 5),
                            height: 200.h,
                            width: 1.sw,
                            child: Obx(
                              () => widget.sessionController.detailLoading.value
                                  ? Skeletonizer(
                                      enabled: widget.sessionController
                                          .detailLoading.value,
                                      effect: ShimmerEffect(
                                        highlightColor: Colors.white,
                                        baseColor: Colors.grey.shade700,
                                      ),
                                      child: ListView.builder(
                                        itemCount: 3,
                                        itemBuilder: (context, index) {
                                          return ParticipantListTile(
                                            backgroundcolor:
                                                Colors.grey.shade700,
                                            buttonBordercolor:
                                                Colors.grey.shade900,
                                            textcolor: AppColors.whiteColor,
                                            textStyle: urbanistFont(
                                              fontsize: 16,
                                              fontweight: FontWeight.w400,
                                            ),
                                            image: AssetsImages.groupImgae,
                                            name: "jack beck",
                                            text: "joined",
                                            onTap: () {},
                                          );
                                        },
                                      ),
                                    )
                                  : ListView.builder(
                                      itemCount: widget.sessionController
                                          .mySessionDetails.value.users?.length,
                                      itemBuilder: (context, index) {
                                        return ParticipantListTile(
                                          backgroundcolor: widget
                                                      .sessionController
                                                      .mySessionDetails
                                                      .value
                                                      .users![index]
                                                      .status! ==
                                                  "Joined"
                                              ? const Color(0xff48C857)
                                                  .withOpacity(0.3)
                                              : AppColors.bordercolor
                                                  .withOpacity(0.5),
                                          buttonBordercolor: widget
                                                      .sessionController
                                                      .mySessionDetails
                                                      .value
                                                      .users![index]
                                                      .status! ==
                                                  "Joined"
                                              ? Colors.green.shade700
                                              : AppColors.bordercolor,
                                          textcolor: AppColors.whiteColor,
                                          textStyle: urbanistFont(
                                            fontsize: 16,
                                            fontweight: FontWeight.w400,
                                          ),
                                          // image: AssetsImages.groupImgae,
                                          image:
                                              '${AppUrl.imageUrl}${widget.sessionController.mySessionDetails.value.users![index].profileId?.profileImage?.file}',
                                          name:
                                              '${widget.sessionController.mySessionDetails.value.users![index].profileId?.firstName} ${widget.sessionController.mySessionDetails.value.users![index].profileId?.lastName} (${widget.sessionController.mySessionDetails.value.users![index].role})',
                                          text: widget
                                              .sessionController
                                              .mySessionDetails
                                              .value
                                              .users![index]
                                              .status!,
                                          onTap: () {},
                                        );
                                      },
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    15.verticalSpace,
                    Container(
                      height: 250.h,
                      width: 363.w,
                      margin: const EdgeInsets.symmetric(
                        horizontal: 16,
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.backgroundColor,
                        borderRadius: BorderRadius.circular(
                          20,
                        ),
                      ),
                      child: Container(
                        margin: EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 5.h,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Updates',
                              style: urbanistFont(
                                fontsize: 18,
                                fontweight: FontWeight.w500,
                              ),
                            ),
                            10.verticalSpace,
                            Obx(
                              () {
                                return widget
                                        .sessionController.detailLoading.value
                                    ? SessionDetailsSkeleton(
                                        enabled: widget.sessionController
                                            .detailLoading.value,
                                        itemCount: 4,
                                        verticalPadding: 5,
                                        highlightColor: Colors.white,
                                        baseColor: Colors.grey.shade700,
                                      )
                                    : SizedBox(
                                        height: 160.h,
                                        child: ListView.builder(
                                          shrinkWrap: true,
                                          itemCount: widget
                                              .sessionController
                                              .mySessionDetails
                                              .value
                                              .updates
                                              ?.length,
                                          itemBuilder: (context, index) {
                                            return Row(
                                              children: [
                                                Text(
                                                  '-',
                                                  style: urbanistFont(
                                                    fontweight: FontWeight.w500,
                                                  ),
                                                ),
                                                15.horizontalSpace,
                                                Expanded(
                                                  child: Text(
                                                    widget
                                                        .sessionController
                                                        .mySessionDetails
                                                        .value
                                                        .updates![index],
                                                    style: urbanistFont(
                                                      fontsize: 15,
                                                      fontweight:
                                                          FontWeight.w500,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            );
                                          },
                                        ),
                                      );
                              },
                            )
                          ],
                        ),
                      ),
                    ),
                    Obx(
                      () {
                        return Skeletonizer(
                          enabled: widget.sessionController.detailLoading.value,
                          effect: ShimmerEffect(
                            highlightColor: Colors.white,
                            baseColor: Colors.grey.shade700,
                          ),
                          child: Column(children: [
                            buildVerticalSpacing(widget.page),
                            buildChatButton(
                                widget.page, widget.sessionController),
                            15.verticalSpace,
                            buildSessionButton(
                                widget.page, widget.sessionController),
                            200.verticalSpace,
                          ]),
                        );
                      },
                    ),
                  ],
                ),
              ),
              Obx(() {
                return widget.sessionController.detailLoading.value
                    ? SizedBox.shrink()
                    : widget.sessionController.sessionStatus.value ==
                            "completed"
                        ? SizedBox.shrink()
                        : widget.page != AppKeys.joinSessionPage
                            ? buildSessionActionButton(
                                context,
                                title: 'End Session',
                                dialogText:
                                    'Are you sure you want to end\nthis session?',
                                isLoading:
                                    widget.sessionController.endSessionLoading,
                                onConfirm: widget.sessionController.endSession,
                                sessionController: widget.sessionController,
                              )
                            : buildSessionActionButton(
                                context,
                                title: 'Leave Session',
                                dialogText:
                                    'Are you sure you want to leave\nthis session?',
                                isLoading: widget
                                    .sessionController.leaveSessionLoading,
                                onConfirm:
                                    widget.sessionController.leaveSession,
                                sessionController: widget.sessionController,
                              );
              })
            ],
          ),
        ),
      ),
    );
  }
}

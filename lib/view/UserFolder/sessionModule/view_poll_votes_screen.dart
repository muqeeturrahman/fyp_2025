import 'package:Fate/res/app_url/app_url.dart';
import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/bdwidget2.dart';
import 'package:Fate/res/components/four_square_components/network_image_exception_widget.dart';
import 'package:Fate/res/components/four_square_components/network_image_progress_indicator.dart';
import 'package:Fate/res/components/session/view_vote_skeleton.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/viewModels/controller/users_controllers/seassion/session_message/session_message_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ViewPollVotesScreen extends StatefulWidget {
  final String sessionStatus;
  const ViewPollVotesScreen({
    super.key,
    required this.sessionStatus,
  });

  @override
  State<ViewPollVotesScreen> createState() => _ViewPollVotesScreenState();
}

class _ViewPollVotesScreenState extends State<ViewPollVotesScreen> {
  final SessionMessageController sessionMessageController =
      Get.put(SessionMessageController());

  @override
  void initState() {
    sessionMessageController.getPollDetails();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BgWidget2(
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
            title: const Text(
              'Poll votes',
              textAlign: TextAlign.center,
            ),
          ),
          body: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GetBuilder<SessionMessageController>(builder: (controller) {
                  return controller.viewVotesLoading.value
                      ? ViewVoteSkeleton(
                          loading: controller.viewVotesLoading.value,
                        )
                      : Container(
                          width: 1.sw,
                          padding: EdgeInsets.symmetric(
                            horizontal: 20.w,
                            vertical: 15.h,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 1.sw,
                                color: const Color.fromARGB(255, 20, 20, 20),
                                padding: EdgeInsets.symmetric(
                                    horizontal: 10.w, vertical: 10.h),
                                child: Text(
                                  sessionMessageController.voteDetail.text
                                      .toString(),
                                  style: urbanistFont(
                                    fontsize: 16.sp,
                                    fontweight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  5.verticalSpace,
                                  ListView.builder(
                                    physics: NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    itemCount: sessionMessageController
                                        .voteDetail.poll?.services?.length,
                                    itemBuilder: (context, index) {
                                      return Container(
                                        margin:
                                            EdgeInsets.symmetric(vertical: 5.h),
                                        color: const Color.fromARGB(
                                            255, 20, 20, 20),
                                        child: Column(
                                          children: [
                                            Container(
                                              margin: EdgeInsets.symmetric(
                                                  vertical: 5.h),
                                              padding: EdgeInsets.only(
                                                  bottom: 10.h,
                                                  right: 10.w,
                                                  left: 10.w),
                                              width: 1.sw,
                                              decoration: BoxDecoration(
                                                // color: AppC,
                                                border: Border(
                                                  bottom: BorderSide(
                                                    color: AppColors.darkGray,
                                                    width: 2,
                                                  ),
                                                ),
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Row(
                                                    children: [
                                                      Container(
                                                        width: 45,
                                                        height: 45,
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.all(
                                                            Radius.circular(
                                                                5.r),
                                                          ),
                                                          color: AppColors
                                                              .backgroundColor,
                                                          border: Border(
                                                            right: BorderSide(
                                                                color: AppColors
                                                                    .whiteColor,
                                                                width: 0.6),
                                                          ),
                                                        ),
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius.all(
                                                            Radius.circular(
                                                                5.r),
                                                          ),
                                                          child:
                                                              sessionMessageController
                                                                      .voteDetail
                                                                      .poll!
                                                                      .services![
                                                                          index]
                                                                      .media!
                                                                      .isNotEmpty
                                                                  ? Image
                                                                      .network(
                                                                      AppUrl.imageUrl +
                                                                          sessionMessageController
                                                                              .voteDetail
                                                                              .poll!
                                                                              .services![index]
                                                                              .media![0]
                                                                              .file!,
                                                                      fit: BoxFit
                                                                          .cover,
                                                                      loadingBuilder: (context,
                                                                          child,
                                                                          loadingProgress) {
                                                                        if (loadingProgress ==
                                                                            null) {
                                                                          return child;
                                                                        }
                                                                        return NetworkImageProgressIndicator(
                                                                          loadingProgress:
                                                                              loadingProgress,
                                                                        );
                                                                      },
                                                                      errorBuilder: (context,
                                                                          exception,
                                                                          stackTrace) {
                                                                        return NetworkImageExceptionWidget(
                                                                          iconSize:
                                                                              30,
                                                                          showErrorText:
                                                                              false,
                                                                          showRetryText:
                                                                              false,
                                                                          onPress:
                                                                              () {},
                                                                        );
                                                                      },
                                                                    )
                                                                  : Container(),
                                                        ),
                                                      ),
                                                      10.horizontalSpace,
                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            sessionMessageController
                                                                    .voteDetail
                                                                    .poll!
                                                                    .services?[
                                                                        index]
                                                                    .title ??
                                                                "",
                                                            style: urbanistFont(
                                                              fontsize: 12,
                                                              fontweight:
                                                                  FontWeight
                                                                      .w400,
                                                              color: AppColors
                                                                  .whiteColor,
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            width: 180,
                                                            child:
                                                                LinearProgressIndicator(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          20.r),
                                                              color: controller
                                                                      .viewVotesLoading
                                                                      .value
                                                                  ? Colors
                                                                      .transparent
                                                                  : AppColors
                                                                      .kPrimary,
                                                              backgroundColor:
                                                                  AppColors
                                                                      .darkGray,
                                                              value: sessionMessageController
                                                                  .countVoteAverage(
                                                                      sessionMessageController
                                                                          .voteDetail
                                                                          .poll!,
                                                                      index),
                                                            ),
                                                          )
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .center,
                                                    children: voteCount(index),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            ListView.builder(
                                                physics:
                                                    NeverScrollableScrollPhysics(),
                                                shrinkWrap: true,
                                                itemCount:
                                                    sessionMessageController
                                                            .voteDetail
                                                            .poll!
                                                            .services![index]
                                                            .votes
                                                            ?.length ??
                                                        0,
                                                itemBuilder:
                                                    (context, profileIndex) {
                                                  return ListTile(
                                                    leading: CircleAvatar(
                                                      backgroundImage: NetworkImage(
                                                          '${AppUrl.imageUrl}${sessionMessageController.voteDetail.poll!.services![index].votes![profileIndex].user!.profileId!.profileImage!.file}'),
                                                    ),
                                                    title: Text(
                                                      sessionMessageController
                                                                  .currentUserId
                                                                  .value ==
                                                              sessionMessageController
                                                                  .voteDetail
                                                                  .poll!
                                                                  .services![
                                                                      index]
                                                                  .votes![
                                                                      profileIndex]
                                                                  .user
                                                                  ?.sId
                                                                  .toString()
                                                          ? "You"
                                                          : "${sessionMessageController.voteDetail.poll!.services![index].votes![profileIndex].user!.profileId!.firstName} ${sessionMessageController.voteDetail.poll!.services![index].votes![profileIndex].user!.profileId!.lastName}",
                                                      style: urbanistFont(
                                                        fontsize: 13.sp,
                                                        fontweight:
                                                            FontWeight.w500,
                                                        color: AppColors
                                                            .whiteColor,
                                                      ),
                                                    ),
                                                    subtitle: Text(
                                                      Utils.dateFormateDayHoursMinutesMeridiem(
                                                          sessionMessageController
                                                              .voteDetail
                                                              .poll!
                                                              .services![index]
                                                              .votes![
                                                                  profileIndex]
                                                              .createdAt
                                                              .toString()),
                                                      style: urbanistFont(
                                                        fontsize: 12.sp,
                                                        fontweight:
                                                            FontWeight.w400,
                                                        color: AppColors
                                                            .greyWhiteColor,
                                                      ),
                                                    ),
                                                  );
                                                })
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                }),
                60.verticalSpace,
              ],
            ),
          ),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerFloat,
          floatingActionButton: Obx(() {
            return sessionMessageController.viewVotesLoading.value
                ? SizedBox.shrink()
                : sessionMessageController.voteDetail.sender?.sId.toString() ==
                        sessionMessageController.currentUserId.value
                    ? AppButton(
                        verticalMargin: 10.h,
                        fontsize: 16,
                        text: 'End Polling',
                        backgroundColor: widget.sessionStatus == "completed"
                            ? Colors.grey
                            : Colors.amber,
                        textColor: AppColors.blackColor,
                        buttonLoader:
                            sessionMessageController.endPollingLoading.value,
                        onPress: () {
                          if (widget.sessionStatus != "completed") {
                            sessionMessageController.endPoll(
                                sessionMessageController.voteDetail.poll!.sId
                                    .toString(),
                                sessionMessageController.voteDetail.sId
                                    .toString());
                          } else {
                            Utils.snackBar("Session",
                                "Session completed, unable to proceed further.");
                          }
                        },
                      )
                    : SizedBox.shrink();
          }),
        ),
      ),
    );
  }

  List<Widget> voteCount(int index) {
    if ((sessionMessageController
                .voteDetail.poll!.services![index].votes?.length ??
            0) >
        1) {
      return [
        Text(
          "${sessionMessageController.voteDetail.poll!.services![index].votes?.length} votes",
          style: urbanistFont(
            fontsize: 10.sp,
            fontweight: FontWeight.w500,
            color: AppColors.whiteColor,
          ),
        ),
        2.horizontalSpace,
        Icon(
          Icons.star,
          color: AppColors.darkGray,
          size: 15,
        )
      ];
    } else {
      return [
        Text(
          "${sessionMessageController.voteDetail.poll!.services![index].votes?.length} vote",
          style: urbanistFont(
            fontsize: 10.sp,
            fontweight: FontWeight.w500,
            color: AppColors.whiteColor,
          ),
        ),
      ];
    }
  }
}

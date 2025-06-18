import 'package:Fate/models/chat/chat_model.dart';
import 'package:Fate/res/app_url/app_url.dart';
import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/app_input.dart';
import 'package:Fate/res/components/bdwidget2.dart';
import 'package:Fate/res/components/four_square_components/network_image_exception_widget.dart';
import 'package:Fate/res/components/four_square_components/network_image_progress_indicator.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/view/UserFolder/serviceModule/get_service_detail_screen.dart';
import 'package:Fate/view/UserFolder/sessionModule/create_session_service_poll.dart';
import 'package:Fate/viewModels/controller/users_controllers/seassion/session_controller.dart';
import 'package:Fate/viewModels/controller/users_controllers/seassion/session_message/session_message_controller.dart';
import 'package:Fate/viewModels/controller/users_controllers/session_chat_controller/session_chat_socket_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class ChatScreen extends StatefulWidget {
  final SessionController sessionController;
  const ChatScreen({required this.sessionController, super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final SessionMessageController sessionMessageController =
      Get.put(SessionMessageController());
  final SessionChatSocketController sessionChatSocketController =
      Get.put(SessionChatSocketController());

  @override
  void initState() {
    sessionMessageController.pagingController =
        PagingController(firstPageKey: 1);
    sessionMessageController.messageScrollController = ScrollController();
    sessionMessageController.pagingController.addPageRequestListener((pageKey) {
      sessionMessageController.getAllMessageBySessionId(pageKey);
    });

    // Listener to toggle the visibility of the "Scroll to Bottom" button

    sessionMessageController.messageScrollController.addListener(() {
      if (sessionMessageController
                  .messageScrollController.position.userScrollDirection ==
              ScrollDirection.reverse &&
          sessionMessageController.messageScrollController.position.pixels >
              100) {
        sessionMessageController.showScrollToBottomButton.value = true;
      } else if (sessionMessageController
                  .messageScrollController.position.userScrollDirection ==
              ScrollDirection.forward &&
          sessionMessageController.messageScrollController.position.atEdge) {
        sessionMessageController.showScrollToBottomButton.value = false;
      }
    });

    super.initState();
  }

  @override
  void dispose() {
    sessionMessageController.pagingController.dispose();
    sessionMessageController.messageScrollController.dispose();
    sessionChatSocketController.disposeSoceket();
    super.dispose();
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
              'Friends Get Together',
              textAlign: TextAlign.center,
            ),
            // actions: [
            //   GestureDetector(
            //     onTap: () {
            //       Get.to(() => const PollingResultScreen());
            //     },
            //     child: Image.asset(AssetsImages.sessionicon),
            //   ),
            // ],
          ),
          body: Stack(
            children: [
              GetBuilder<SessionMessageController>(builder: (controller) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      height: 0.8.sh,
                      // color: Colors.amber,
                      child: PagedListView<int, Result>(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 10),
                        reverse: true,
                        pagingController:
                            sessionMessageController.pagingController,
                        scrollController:
                            sessionMessageController.messageScrollController,
                        builderDelegate: PagedChildBuilderDelegate<Result>(
                          firstPageProgressIndicatorBuilder: (context) {
                            return SizedBox(
                              width: 60.w,
                              height: 60.h,
                              child: Center(
                                child: CircularProgressIndicator(
                                  color: Colors.amber,
                                ),
                              ),
                            );
                          },
                          newPageProgressIndicatorBuilder: (context) {
                            return SizedBox(
                              width: 60.w,
                              height: 60.h,
                              child: Center(
                                child: CircularProgressIndicator(
                                  color: Colors.amber,
                                ),
                              ),
                            );
                          },
                          itemBuilder: (context, item, index) {
                            if (controller.currentUserId.value ==
                                item.sender?.sId) {
                              if (item.poll == null) {
                                // sender
                                return MessageCard(
                                  backgroundcolor: AppColors.whiteColor,
                                  profileImage:
                                      "${item.sender?.profileId?.profileImage?.file}",
                                  sender:
                                      "${item.sender!.profileId!.firstName} ${item.sender!.profileId!.lastName}",
                                  message: item.text ?? "",
                                  time:
                                      controller.convertDateInToTimeAgo(index),
                                  isSenderSide: true,
                                  status: item.status.toString(),
                                );
                              } else {
                                // sender poll
                                return MessagePollCard(
                                  sessionStatus: widget
                                      .sessionController.sessionStatus.value,
                                  messageId: item.sId.toString(),
                                  sessionId: widget.sessionController
                                      .selectedSessionID.value,
                                  messageIndex: index,
                                  title: item.text.toString(),
                                  backgroundcolor: AppColors.whiteColor,
                                  profileImage:
                                      "${item.sender?.profileId?.profileImage?.file}",
                                  sender:
                                      "${item.sender!.profileId!.firstName} ${item.sender!.profileId!.lastName}",
                                  message: item.text ?? "",
                                  time:
                                      controller.convertDateInToTimeAgo(index),
                                  isSenderSide: true,
                                  status: item.status.toString(),
                                  poll: item.poll!,
                                  sessionMessageController:
                                      sessionMessageController,
                                );
                              }
                            } else {
                              if (item.poll == null) {
                                // reciver
                                return MessageCard(
                                  backgroundcolor: AppColors.backgroundColor,
                                  profileImage:
                                      "${item.sender?.profileId?.profileImage?.file}",
                                  sender:
                                      "${item.sender!.profileId!.firstName} ${item.sender!.profileId!.lastName}",
                                  message: item.text ?? "",
                                  time:
                                      controller.convertDateInToTimeAgo(index),
                                  isSenderSide: false,
                                  status: "success",
                                );
                              } else {
                                // reviver poll
                                return MessagePollCard(
                                  sessionStatus: widget
                                      .sessionController.sessionStatus.value,
                                  messageId: item.sId.toString(),
                                  sessionId: widget.sessionController
                                      .selectedSessionID.value,
                                  messageIndex: index,
                                  title: item.text.toString(),
                                  backgroundcolor: AppColors.backgroundColor,
                                  profileImage:
                                      "${item.sender?.profileId?.profileImage?.file}",
                                  sender:
                                      "${item.sender!.profileId!.firstName} ${item.sender!.profileId!.lastName}",
                                  message: item.text ?? "",
                                  time:
                                      controller.convertDateInToTimeAgo(index),
                                  isSenderSide: false,
                                  status: item.status.toString(),
                                  poll: item.poll!,
                                  sessionMessageController:
                                      sessionMessageController,
                                );
                              }
                            }
                          },
                        ),
                      ),
                    ),
                  ],
                );
              }),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: widget.sessionController.sessionStatus.value ==
                        "completed"
                    ? Container(
                        color: const Color.fromARGB(216, 36, 35, 35),
                        height: 0.1.sh,
                        alignment: Alignment.center,
                        padding: EdgeInsets.symmetric(horizontal: 60.w),
                        child: Text(
                          textAlign: TextAlign.center,
                          'The session has concluded, and message sending is no longer permitted',
                          style: urbanistFont(
                            fontsize: 13.sp,
                            fontweight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      )
                    : AppInput(
                        inputWidth: 1.sw,
                        controller:
                            sessionMessageController.messageEditingController,
                        placeHolder: 'Send your message',
                        prefixIcon: Image.asset('assets/emojiselect.png'),
                        onEnventSumbit: (p0) {
                          sessionMessageController.sendMessage();
                        },
                        backColor: AppColors.backgroundColor2,
                        postfixIcon: SizedBox(
                          width: 60,
                          child: Row(
                            children: [
                              GestureDetector(
                                  onTap: () {
                                    Get.to(() => CreateSessionServicePollScreen(
                                          sessionController:
                                              widget.sessionController,
                                          sessionMessageController:
                                              sessionMessageController,
                                        ));
                                  },
                                  child: Image.asset('assets/media.png')),
                              5.horizontalSpace,
                              GestureDetector(
                                onTap: () {
                                  sessionMessageController.sendMessage();
                                },
                                child: Image.asset('assets/send.png'),
                              ),
                            ],
                          ),
                        ),
                      ),
              ),
              Obx(() {
                return sessionMessageController.showScrollToBottomButton.value
                    ? Positioned(
                        bottom: 100.h,
                        right: 25.w,
                        child: GestureDetector(
                          onTap: () {
                            sessionMessageController.scrollToBottom();
                          },
                          child: Container(
                            width: 35.r,
                            height: 35.r,
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.backgroundColor,
                                  blurRadius: 5,
                                  spreadRadius: 0.1,
                                )
                              ],
                              color: AppColors.backgroundColor,
                              borderRadius: BorderRadius.circular(50.r),
                            ),
                            child: Icon(
                              Icons.keyboard_double_arrow_down_rounded,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),
                      )
                    : SizedBox.shrink();
              }),
            ],
          ),
        ),
      ),
    );
  }
}

class MessageCard extends StatelessWidget {
  final String sender;
  final String message;
  final String time;
  final bool isSenderSide;
  final Color backgroundcolor;
  final String profileImage;
  final String status;

  const MessageCard({
    super.key,
    required this.sender,
    required this.message,
    required this.time,
    required this.isSenderSide,
    required this.backgroundcolor,
    required this.profileImage,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isSenderSide ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        width: 0.7.sw,
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.symmetric(
          horizontal: 17,
          vertical: 15,
        ),
        decoration: BoxDecoration(
          color: backgroundcolor,
          border: Border.all(
            color: Colors.amber,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(
            21,
          ),
        ),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    profileImage != "null"
                        ? CircleAvatar(
                            radius: 20.r,
                            backgroundColor: AppColors.backgroundColor,
                            backgroundImage: NetworkImage(
                              AppUrl.imageUrl + profileImage,
                            ),
                          )
                        : CircleAvatar(
                            radius: 20.r,
                            child: Image.asset(
                              'assets/user1.png',
                            ),
                          ),
                    14.horizontalSpace,
                    Text(
                      sender,
                      style: urbanistFont(
                          fontsize: 16,
                          fontweight: FontWeight.w600,
                          color: isSenderSide
                              ? AppColors.blackColor
                              : AppColors.whiteColor),
                    ),
                  ],
                ),
                12.verticalSpace,
                Text(
                  message,
                  style: urbanistFont(
                      fontsize: 12,
                      fontweight: FontWeight.w400,
                      color: isSenderSide
                          ? const Color(0xff6D6D6D)
                          : Colors.white),
                ),
                25.verticalSpace,
              ],
            ),
            Positioned(
              right: 0,
              bottom: 0,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    time,
                    style: urbanistFont(
                        fontsize: 10,
                        fontweight: FontWeight.w500,
                        color: isSenderSide
                            ? const Color(0xff6D6D6D)
                            : Colors.white),
                  ),
                  5.horizontalSpace,
                  status == "pending"
                      ? Container(
                          padding: EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: Color.fromARGB(255, 255, 206, 0),
                            borderRadius: BorderRadius.circular(5.r),
                          ),
                          child: Icon(
                            Icons.watch_later_outlined,
                            size: 12,
                          ),
                        )
                      : Image.asset('assets/tick-square.png'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MessagePollCard extends StatelessWidget {
  final int messageIndex;
  final String sender;
  final String sessionId;
  final String messageId;
  final String title;
  final String message;
  final String time;
  final bool isSenderSide;
  final Color backgroundcolor;
  final String profileImage;
  final String status;
  final Poll poll;
  final String sessionStatus;
  final SessionMessageController sessionMessageController;

  const MessagePollCard({
    super.key,
    required this.messageIndex,
    required this.title,
    required this.sessionId,
    required this.messageId,
    required this.sender,
    required this.message,
    required this.time,
    required this.isSenderSide,
    required this.backgroundcolor,
    required this.profileImage,
    required this.status,
    required this.poll,
    required this.sessionStatus,
    required this.sessionMessageController,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isSenderSide ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        width: 0.7.sw,
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.symmetric(
          horizontal: 17,
          vertical: 15,
        ),
        decoration: BoxDecoration(
          color: backgroundcolor,
          border: Border.all(
            color: Colors.amber,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(
            21,
          ),
        ),
        child: poll.pollingStatus == "Completed"
            ? Column(
                children: [
                  Text(
                    "Polling Ended",
                    style: urbanistFont(
                        fontsize: 15.sp,
                        fontweight: FontWeight.w600,
                        color: isSenderSide
                            ? AppColors.blackColor
                            : AppColors.whiteColor),
                  ),
                  10.verticalSpace,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Top Result",
                        style: urbanistFont(
                          fontsize: 13.sp,
                          fontweight: FontWeight.w500,
                          color: isSenderSide
                              ? AppColors.blackColor
                              : AppColors.kPrimary,
                        ),
                      ),
                      ListTile(
                        minTileHeight: 45,
                        contentPadding: EdgeInsets.all(0),
                        leading: poll.recommendedService!.user!.profileId!
                                    .profileImage ==
                                null
                            ? CircleAvatar(
                                radius: 15.r,
                                backgroundColor: AppColors.greyWhiteColor,
                              )
                            : CircleAvatar(
                                radius: 15.r,
                                backgroundColor: AppColors.greyWhiteColor,
                                backgroundImage: NetworkImage(
                                    '${AppUrl.imageUrl}${poll.recommendedService!.user!.profileId!.profileImage!.file.toString()}'),
                              ),
                        horizontalTitleGap: 0,
                        title: Text(
                          poll.recommendedService!.user!.profileId!
                              .bussinessName
                              .toString(),
                          style: urbanistFont(
                            fontsize: 13.sp,
                            fontweight: FontWeight.w600,
                            color: isSenderSide
                                ? AppColors.blackColor
                                : AppColors.whiteColor,
                          ),
                        ),
                      ),
                      Text(
                        "${poll.recommendedService!.activityType.toString().capitalize} - ${poll.recommendedService!.title.toString().capitalize}",
                        style: urbanistFont(
                          fontsize: 13.sp,
                          fontweight: FontWeight.w600,
                          color: isSenderSide
                              ? AppColors.blackColor
                              : AppColors.whiteColor,
                        ),
                      ),
                      10.verticalSpace,
                      AppButton(
                        text: "Book Activity",
                        textColor: AppColors.blackColor,
                        backgroundColor: Colors.amber,
                        verticalMargin: 10.h,
                        horizontalMargin: 2.w,
                        fontsize: 13.sp,
                        onPress: () {
                          Get.to(() => GetServiceDetailScreen(
                                serviceId:
                                    poll.recommendedService!.sId.toString(),
                              ));
                        },
                      )
                    ],
                  )
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      profileImage != "null"
                          ? CircleAvatar(
                              radius: 20.r,
                              backgroundColor: AppColors.backgroundColor,
                              backgroundImage:
                                  NetworkImage(AppUrl.imageUrl + profileImage),
                            )
                          : CircleAvatar(
                              radius: 20.r,
                              child: Image.asset(
                                'assets/user1.png',
                              ),
                            ),
                      14.horizontalSpace,
                      Text(
                        sender,
                        style: urbanistFont(
                            fontsize: 16,
                            fontweight: FontWeight.w600,
                            color: isSenderSide
                                ? AppColors.blackColor
                                : AppColors.whiteColor),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      12.verticalSpace,
                      Text(
                        title,
                        style: urbanistFont(
                          fontsize: 13.sp,
                          fontweight: FontWeight.w500,
                          color: isSenderSide
                              ? AppColors.blackColor
                              : AppColors.whiteColor,
                        ),
                      ),
                      5.verticalSpace,
                      ListView.builder(
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: poll.services?.length,
                        itemBuilder: (context, index) {
                          bool currentUserVoted =
                              poll.services![index].votes!.any(
                            (element) =>
                                element.user?.sId ==
                                sessionMessageController.currentUserId.value,
                          );
                          return GestureDetector(
                            onTap: () {
                              if (sessionStatus != "completed") {
                                // sessionMessageController.votePollEmit(
                                //     messageIndex,
                                //     index,
                                //     sessionMessageController
                                //         .userController.user.value.user!);

                                sessionMessageController.votePoll(
                                  messageIndex,
                                  index,
                                  sessionMessageController
                                      .userController.user.value.user!,
                                );
                              }
                            },
                            child: Container(
                              margin: EdgeInsets.all(5.r),
                              width: 1.sw,
                              decoration: BoxDecoration(
                                color: currentUserVoted
                                    ? Colors.amber
                                    : Colors.transparent,
                                border: Border.all(
                                  color: isSenderSide
                                      ? currentUserVoted
                                          ? Colors.amber
                                          : Colors.black45
                                      : AppColors.whiteColor,
                                  width: 0.6,
                                ),
                                borderRadius: BorderRadius.circular(
                                  5.r,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        width: 45,
                                        height: 45,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(5.r),
                                          ),
                                          color: AppColors.backgroundColor,
                                          border: Border(
                                            right: BorderSide(
                                                color: isSenderSide
                                                    ? Colors.black45
                                                    : AppColors.whiteColor,
                                                width: 0.6),
                                          ),
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(5.r),
                                          ),
                                          child: poll.services![index].media!
                                                  .isNotEmpty
                                              ? Image.network(
                                                  AppUrl.imageUrl +
                                                      poll.services![index]
                                                          .media![0].file!,
                                                  fit: BoxFit.cover,
                                                  loadingBuilder: (context,
                                                      child, loadingProgress) {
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
                                                      exception, stackTrace) {
                                                    return NetworkImageExceptionWidget(
                                                      iconSize: 30,
                                                      showErrorText: false,
                                                      showRetryText: false,
                                                      onPress: () {},
                                                    );
                                                  },
                                                )
                                              : SizedBox.shrink(),
                                        ),
                                      ),
                                      10.horizontalSpace,
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            poll.services?[index].title ?? "",
                                            style: urbanistFont(
                                              fontsize: 12,
                                              fontweight: FontWeight.w400,
                                              color: isSenderSide
                                                  ? currentUserVoted
                                                      ? AppColors.whiteColor
                                                      : const Color(0xff6D6D6D)
                                                  : AppColors.whiteColor,
                                            ),
                                          ),
                                          SizedBox(
                                            width: 110,
                                            child: LinearProgressIndicator(
                                              borderRadius:
                                                  BorderRadius.circular(20.r),
                                              color: isSenderSide
                                                  ? currentUserVoted
                                                      ? AppColors.whiteColor
                                                      : AppColors.kPrimary
                                                  : currentUserVoted
                                                      ? AppColors.whiteColor
                                                      : AppColors.kPrimary,
                                              backgroundColor: isSenderSide
                                                  ? AppColors.lightGray
                                                  : AppColors.darkGray,
                                              value: sessionMessageController
                                                  .countVoteAverage(
                                                      poll, index),
                                            ),
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                  OverlappingVoterProfile(
                                    poll: poll,
                                    serviceIndex: index,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      10.verticalSpace,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            time,
                            style: urbanistFont(
                                fontsize: 10,
                                fontweight: FontWeight.w500,
                                color: isSenderSide
                                    ? const Color(0xff6D6D6D)
                                    : Colors.white),
                          ),
                          5.horizontalSpace,
                          status == "pending"
                              ? Container(
                                  padding: EdgeInsets.all(2),
                                  decoration: BoxDecoration(
                                    color: Color.fromARGB(255, 255, 206, 0),
                                    borderRadius: BorderRadius.circular(5.r),
                                  ),
                                  child: Icon(
                                    Icons.watch_later_outlined,
                                    size: 12,
                                  ),
                                )
                              : Image.asset('assets/tick-square.png'),
                        ],
                      ),
                      15.verticalSpace,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: () {
                              sessionMessageController.viewPoll(
                                  sessionId, messageId, sessionStatus);
                            },
                            child: Text(
                              "View votes",
                              style: urbanistFont(
                                fontsize: 13.sp,
                                fontweight: FontWeight.w800,
                                color: Colors.amber,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
      ),
    );
  }
}

class OverlappingVoterProfile extends StatelessWidget {
  const OverlappingVoterProfile({
    super.key,
    required this.poll,
    required this.serviceIndex,
  });

  final Poll poll;
  final int serviceIndex;

  @override
  Widget build(BuildContext context) {
    return Container(
        width: 50.w,
        height: 30.h,
        alignment: Alignment.center,
        // decoration: BoxDecoration(color: Colors.amber),
        child: Stack(
          alignment: AlignmentDirectional.center,
          children: List.generate(
            (poll.services?[serviceIndex].votes?.length ?? 0) >= 3
                ? 4
                : (poll.services?[serviceIndex].votes?.length ?? 0),
            (pollIndex) {
              return Positioned(
                left: pollIndex * 10.0,
                child: pollIndex == 3
                    ? SizedBox(
                        width: 22.r,
                        height: 22.r,
                        child: Icon(
                          Icons.add,
                          color: Colors.black38,
                          size: 20,
                        ),
                      )
                    : Container(
                        width: 22.r,
                        height: 22.r,
                        decoration: BoxDecoration(
                          color: Colors.black45,
                          border: Border.all(
                            color: Colors.white,
                          ),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20.r),
                          child: Image.network(
                            AppUrl.imageUrl +
                                poll.services![serviceIndex].votes![pollIndex]
                                    .user!.profileId!.profileImage!.file!,
                            fit: BoxFit.cover,
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return NetworkImageProgressIndicator(
                                loadingProgress: loadingProgress,
                              );
                            },
                            errorBuilder: (context, exception, stackTrace) {
                              return NetworkImageExceptionWidget(
                                iconSize: 15,
                                showErrorText: false,
                                showRetryText: false,
                                onPress: () {},
                              );
                            },
                          ),
                        ),
                      ),
              );
            },
          ),
        ));
  }
}

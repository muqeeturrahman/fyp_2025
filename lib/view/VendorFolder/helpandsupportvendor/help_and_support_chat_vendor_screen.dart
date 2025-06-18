import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/res/components/app_input.dart';
import 'package:Fate/res/components/bdwidget2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';

class HelpAndSupportChat extends StatelessWidget {
  const HelpAndSupportChat({super.key});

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
                  Get.back();
                },
                child: Image.asset(AssetsImages.backbutton)),
            title: Text(
              'Help & Support',
              style: urbanistFont(fontsize: 24, fontweight: FontWeight.w600),
            ),
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      Text(
                        'Ticket#123456',
                        style: urbanistFont(
                            fontsize: 18, fontweight: FontWeight.w600),
                      ),
                      16.verticalSpace,
                      const MessegeCard(
                        isverified: true,
                      ),
                      47.verticalSpace,
                      const SupportCard(isverified: false),
                      18.verticalSpace,
                      const MessegeResponse(
                        isverified: true,
                      ),
                    ],
                  ),
                ),
              ),
              const SendMessageWidget(),
            ],
          ),
        ),
      ),
    );
  }
}

class MessegeCard extends StatelessWidget {
  final bool isverified;
  const MessegeCard({super.key, required this.isverified});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 236.h,
      width: 345.w,
      decoration: BoxDecoration(
        color: AppColors.backgroundColor,
        borderRadius: BorderRadius.circular(20),
        border: GradientBoxBorder(
          gradient: LinearGradient(
            colors: [
              const Color(0xFFFFCE00).withOpacity(0.3),
              Colors.black,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          width: 1,
        ),
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 17, vertical: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Stack(
                  children: [
                    Image.asset(
                      'assets/user1.png',
                      scale: 1.5,
                    ),
                    if (isverified)
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Image.asset(
                          'assets/tickicon.png',
                          scale: 0.7,
                        ),
                      ),
                  ],
                ),
                10.horizontalSpace,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Kevin Martin',
                      style: urbanistFont(
                          fontsize: 16, fontweight: FontWeight.w600),
                    ),
                    Text(
                      'sent 22 days ago',
                      style: urbanistFont(
                          fontsize: 10, fontweight: FontWeight.w500),
                    )
                  ],
                ),
              ],
            ),
            5.verticalSpace,
            Image.asset('assets/lineimage.png'),
            10.verticalSpace,
            Text(
              'Problem of regarding appointments',
              style: urbanistFont(
                  fontsize: 14,
                  color: Colors.amber,
                  fontweight: FontWeight.w600),
            ),
            10.verticalSpace,
            Text(
              'Hello, I have been facing this for more than 4-5 days.Please resolve the issue of appointment, it doesnt create new appoints on coaches',
              style: urbanistFont(fontsize: 12, fontweight: FontWeight.w400),
            ),
            5.verticalSpace,
            Image.asset('assets/lineimage.png'),
            10.verticalSpace,
            Row(
              children: [
                Image.asset('assets/attachment.png'),
                9.horizontalSpace,
                Text(
                  'attachments',
                  style:
                      urbanistFont(fontsize: 14, fontweight: FontWeight.w500),
                ),
              ],
            ),
            5.verticalSpace,
            Row(
              children: [
                Text(
                  'Image-001',
                  style:
                      urbanistFont(fontsize: 12, fontweight: FontWeight.w500),
                ),
                15.horizontalSpace,
                Text(
                  'Image-001',
                  style:
                      urbanistFont(fontsize: 12, fontweight: FontWeight.w500),
                ),
                15.horizontalSpace,
                Text(
                  'Image-001',
                  style:
                      urbanistFont(fontsize: 12, fontweight: FontWeight.w500),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SupportCard extends StatelessWidget {
  final bool isverified;
  const SupportCard({super.key, required this.isverified});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        height: 159.h,
        width: 301.w,
        decoration: BoxDecoration(
          color: const Color(0xffABABAB),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 17, vertical: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Stack(
                    children: [
                      Image.asset(
                        'assets/user1.png',
                        scale: 1.5,
                      ),
                      if (isverified)
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Image.asset(
                            'assets/tickicon.png',
                            scale: 0.7,
                          ),
                        ),
                    ],
                  ),
                  10.horizontalSpace,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Support',
                        style: urbanistFont(
                            fontsize: 16,
                            fontweight: FontWeight.w600,
                            color: AppColors.blackColor),
                      ),
                      Text(
                        '2 hours ago',
                        style: urbanistFont(
                            fontsize: 10,
                            fontweight: FontWeight.w500,
                            color: AppColors.blackColor),
                      )
                    ],
                  ),
                ],
              ),
              5.verticalSpace,
              Image.asset('assets/lineimage.png'),
              10.verticalSpace,
              Text(
                'Reply to ticket #301',
                style: urbanistFont(
                  fontsize: 14,
                  color: Colors.black,
                  fontweight: FontWeight.w600,
                ),
              ),
              10.verticalSpace,
              Text(
                'Hello Kevin Martin,\nThankyou for reaching out support',
                style: urbanistFont(
                    fontsize: 12,
                    fontweight: FontWeight.w400,
                    color: AppColors.blackColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MessegeResponse extends StatelessWidget {
  final bool isverified;
  const MessegeResponse({super.key, required this.isverified});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        height: 130.h,
        width: 303.w,
        decoration: BoxDecoration(
          color: AppColors.backgroundColor,
          borderRadius: BorderRadius.circular(20),
          border: GradientBoxBorder(
            gradient: LinearGradient(
              colors: [
                const Color(0xFFFFCE00).withOpacity(0.3),
                Colors.black,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            width: 1,
          ),
        ),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 17, vertical: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Stack(
                    children: [
                      Image.asset(
                        'assets/user1.png',
                        scale: 1.5,
                      ),
                      if (isverified)
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Image.asset(
                            'assets/tickicon.png',
                            scale: 0.7,
                          ),
                        ),
                    ],
                  ),
                  10.horizontalSpace,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Kevin Martin',
                        style: urbanistFont(
                          fontsize: 16,
                          fontweight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '2 hours ago',
                        style: urbanistFont(
                          fontsize: 10,
                          fontweight: FontWeight.w500,
                        ),
                      )
                    ],
                  ),
                ],
              ),
              5.verticalSpace,
              Image.asset('assets/lineimage.png'),
              10.verticalSpace,
              Text(
                'Hello Kevin Martin,\nThankyou for reaching out support',
                style: urbanistFont(
                  fontsize: 12,
                  fontweight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SendMessageWidget extends StatelessWidget {
  const SendMessageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return AppInput(
      placeHolder: 'Send your message',
      prefixIcon: Image.asset('assets/emojiselect.png'),
      postfixIcon: SizedBox(
        width: 60,
        child: Row(
          children: [
            Image.asset('assets/media.png'),
            5.horizontalSpace,
            Image.asset('assets/send.png'),
          ],
        ),
      ),
    );
  }
}

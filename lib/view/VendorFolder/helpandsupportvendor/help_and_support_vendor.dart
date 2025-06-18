import 'package:Fate/res/assets/assets_icons.dart';
import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/view/VendorFolder/helpandsupportvendor/help_and_support_chat_vendor_screen.dart';
import 'package:Fate/view/VendorFolder/helpandsupportvendor/submit_ticket_vendor.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/bdwidget2.dart';
import 'package:Fate/res/components/custom_help_and_support_container_vendor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class HelpAndSupportScreen extends StatefulWidget {
  const HelpAndSupportScreen({super.key});

  @override
  State<HelpAndSupportScreen> createState() => _HelpAndSupportScreenState();
}

class _HelpAndSupportScreenState extends State<HelpAndSupportScreen> {
  var startindex = 0;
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
            actions: [
              GestureDetector(
                onTap: () {
                  Get.to(() => const SubmitTicketVendorScreen());
                },
                child: SvgPicture.asset(
                  AssetsIcons.addSvg,
                  height: 35,
                ),
              ),
              10.horizontalSpace,
            ],
          ),
          body: Container(
            margin: const EdgeInsets.symmetric(horizontal: 15),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  10.verticalSpace,
                  FittedBox(
                    child: SizedBox(
                      width: 1.sw,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppButton(
                            onPress: () {
                              startindex = 0;
                              setState(() {});
                            },
                            text: 'All Tickets',
                            textColor:
                                startindex == 0 ? Colors.black : Colors.white,
                            backgroundColor: startindex == 0
                                ? Colors.amber
                                : const Color(0xFF161616),
                            minWidth: 110,
                            horizontalMargin: 0,
                            verticalMargin: 10,
                            fontsize: 12,
                          ),
                          5.horizontalSpace,
                          AppButton(
                            onPress: () {
                              startindex = 1;
                              setState(() {});
                            },
                            text: 'Open Tickets',
                            textColor:
                                startindex == 1 ? Colors.black : Colors.white,
                            backgroundColor: startindex == 1
                                ? Colors.amber
                                : const Color(0xFF161616),
                            minWidth: 110,
                            horizontalMargin: 0,
                            verticalMargin: 10,
                            fontsize: 12,
                          ),
                          5.horizontalSpace,
                          AppButton(
                            onPress: () {
                              startindex = 2;
                              setState(() {});
                            },
                            text: 'Resolved tickets',
                            textColor:
                                startindex == 2 ? Colors.black : Colors.white,
                            backgroundColor: startindex == 2
                                ? Colors.amber
                                : const Color(0xFF161616),
                            minWidth: 110,
                            horizontalMargin: 0,
                            verticalMargin: 10,
                            fontsize: 12,
                          ),
                        ],
                      ),
                    ),
                  ),
                  24.verticalSpace,
                  Text(
                    'Support Tickets',
                    style:
                        urbanistFont(fontsize: 18, fontweight: FontWeight.w600),
                  ),
                  20.verticalSpace,
                  if (startindex == 0)
                    SizedBox(
                      height: 1.sh,
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: 5,
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              Get.to(() => const HelpAndSupportChat());
                            },
                            child: const CustomHelpAndSupport(
                              textforstatus: '#301/Status',
                              open: 'Open',
                              date: '10-July-2024',
                              problemtext: 'Problem of regarding appointments',
                              facingissue:
                                  'Hello, I have been facing this since 4 days....',
                            ),
                          );
                        },
                      ),
                    ),
                  if (startindex == 1)
                    SizedBox(
                      height: 1.sh,
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: 5,
                        itemBuilder: (context, index) {
                          return const CustomHelpAndSupport(
                            textforstatus: '#301/Status',
                            open: 'Open',
                            date: '10-July-2024',
                            problemtext: 'Problem of regarding appointments',
                            facingissue:
                                'Hello, I have been facing this since 4 days....',
                          );
                        },
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

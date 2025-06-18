import 'package:dotted_border/dotted_border.dart';
import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/view/VendorFolder/AdMobileOfVendor/scheduledcampaign_screen.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/app_input.dart';
import 'package:Fate/res/components/bdwidget2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CampaignScreen extends StatelessWidget {
  const CampaignScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BgWidget2(
      children: SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.transparentcolor,
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: AppColors.transparentcolor,
            leading: Image.asset(AssetsImages.backbutton),
            title: Text(
              'Create Campaign',
              style: urbanistFont(fontsize: 24, fontweight: FontWeight.w600),
            ),
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppInput(
                placeHolder: 'Add title here',
                label: 'Title',
                verticalPadding: 15,
              ),
              const AppInput(
                placeHolder: 'Write description...',
                label: 'Description',
                maxLines: 5,
              ),
              Container(
                margin: const EdgeInsets.only(left: 25),
                child: DottedBorder(
                  borderType: BorderType.RRect,
                  radius: const Radius.circular(21),
                  padding: const EdgeInsets.all(6),
                  color: const Color(0xFF947700),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(21)),
                    child: Container(
                      height: 123.h,
                      width: 340.w,
                      color: AppColors.backgroundColor,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(AssetsImages.uploadimage),
                          Text(
                            'Upload Image',
                            style: urbanistFont(
                              fontsize: 14,
                              fontweight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              12.verticalSpace,
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 25),
                child: Text(
                  'Uploaded image size must be 363px X 48px',
                  style:
                      urbanistFont(fontsize: 12, fontweight: FontWeight.w400),
                ),
              ),
              32.verticalSpace,
              AppButton(
                onPress: () {
                  Get.to(() => const ScheduledCampaignScreen());
                },
                text: 'Continue',
                backgroundColor: Colors.amber,
                textColor: AppColors.blackColor,
                fontweight: FontWeight.w700,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

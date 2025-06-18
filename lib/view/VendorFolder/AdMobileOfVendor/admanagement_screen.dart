import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/ad_management_custom_card.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/bdwidget2.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/view/VendorFolder/AdMobileOfVendor/create_campaign_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AdManagementScreenVendor extends StatelessWidget {
  const AdManagementScreenVendor({super.key});

  @override
  Widget build(BuildContext context) {
    return BgWidget2(
      children: SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.transparentcolor,
          appBar: AppBar(
            centerTitle: true,
            title: Text(
              'Ads Management',
              style: urbanistFont(fontsize: 24, fontweight: FontWeight.w600),
            ),
            backgroundColor: AppColors.transparentcolor,
            leading: GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Image.asset(AssetsImages.backbutton),
            ),
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 5,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                        onTap: () {},
                        child: GestureDetector(
                          onTap: () {
                            // Get.to(() => ServicesDetailVendorScreen());
                          },
                          child: const AdManagementCustomCard(),
                        ));
                  },
                ),
              ],
            ),
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: AppButton(
              text: 'Create New Campaign',
              backgroundColor: Colors.amber,
              textColor: AppColors.blackColor,
              // verticalMargin: 10,
              onPress: () {
                Get.to(() => const CampaignScreen());
              },
            ),
          ),
        ),
      ),
    );
  }
}

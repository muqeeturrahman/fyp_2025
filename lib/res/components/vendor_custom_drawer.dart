import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/cancel_booking_dialog.dart';
import 'package:Fate/res/components/drawer_card.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/view/VendorFolder/AdMobileOfVendor/admanagement_screen.dart';
import 'package:Fate/view/Setting_screen/setting_screen.dart';
import 'package:Fate/view/VendorFolder/helpandsupportvendor/help_and_support_vendor.dart';
import 'package:Fate/view/VendorFolder/paymentModule/subscription_screen.dart';
import 'package:Fate/view/login/login_view.dart';
import 'package:Fate/view/navbar/nav.dart';
import 'package:Fate/viewModels/controller/nav/nav_controller.dart';
import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';
import 'package:Fate/viewModels/controller/users_controllers/vendor_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class VendorCustomDrawer extends StatefulWidget {
  const VendorCustomDrawer({super.key});

  @override
  State<VendorCustomDrawer> createState() => _VendorCustomDrawerState();
}

class _VendorCustomDrawerState extends State<VendorCustomDrawer> {
  final vendorController = Get.put(VendorController());
  final navController = Get.put(NavController());
  UserPreferences userPreferences = UserPreferences();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      width: 0.8.sw,
      height: 1.sh,
      decoration: const BoxDecoration(
        color: AppColors.blackColor,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
      ),
      child: Column(
        children: [
          64.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                  onTap: () {
                    Get.close(1);
                  },
                  child: Image.asset(AssetsImages.cancelicon)),
              Text(
                'Menu',
                style: urbanistFont(fontsize: 18, fontweight: FontWeight.w600),
              ),
            ],
          ),
          32.verticalSpace,
          GestureDetector(
            onTap: () {
              // navigate to the profile
              Get.back();
              navController.onItemTaapped(1);
              Get.to(() => const Nav());
            },
            child: Row(
              children: [
                Container(
                  width: 50.r,
                  height: 50.r,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.kPrimary, width: 1),
                      boxShadow: const [
                        BoxShadow(
                            color: AppColors.kPrimaryShadowColor,
                            blurRadius: 20,
                            spreadRadius: 1)
                      ],
                      image: DecorationImage(
                          fit: BoxFit.cover,
                          image: vendorController.getProfileImage())),
                ),
                12.horizontalSpace,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      vendorController
                          .vendor.value.user!.profileId!.bussinessName
                          .toString(),
                      style: urbanistFont(
                        fontsize: 18.0,
                        fontweight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      vendorController.vendor.value.user!.email.toString(),
                      style: urbanistFont(
                        fontsize: 12.0,
                        fontweight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          32.verticalSpace,
          Image.asset('assets/lineimage.png'),
          32.verticalSpace,
          DrawerCard(
            image: AssetsImages.homedrawer,
            text: 'Home',
            ontap: () {
              Navigator.pop(context);
              navController.onItemTaapped(0);
            },
          ),
          DrawerCard(
            image: AssetsImages.myadd,
            text: 'My Ads',
            ontap: () {
              Get.to(() => const AdManagementScreenVendor());
            },
          ),
          DrawerCard(
            image: AssetsImages.subscription,
            text: 'Subscription',
            ontap: () {
              Get.to(() => const SubscriptionScreen());
            },
          ),
          DrawerCard(
            image: AssetsImages.helpandsupport,
            text: 'Help & Support',
            ontap: () {
              Get.to(() => const HelpAndSupportScreen());
            },
          ),
          DrawerCard(
            image: AssetsImages.settings,
            text: 'Settings',
            ontap: () {
              Get.to(() => const SettingScreen());
            },
          ),
          100.verticalSpace,
          GestureDetector(
            onTap: () {
              showDialog(
                  barrierColor: Colors.black,
                  context: context,
                  builder: (BuildContext context) {
                    return CancelBookingDialog(
                      ontap1: () {
                        userPreferences
                            .removeUserToken()
                            .then((value) => debugPrint(value.toString()));
                        Utils.snackBar("Logout", "logout successfully");
                        Get.offAll(() => const LoginScreen());
                      },
                      ontap2: () {
                        Get.close(1);
                      },
                      text1: 'Logout',
                      text2: 'Are you sure you want to logout?',
                    );
                  });
            },
            child: Row(
              children: [
                Image.asset(AssetsImages.logout),
                10.horizontalSpace,
                Text(
                  'Logout',
                  style:
                      urbanistFont(fontsize: 16, fontweight: FontWeight.w600),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

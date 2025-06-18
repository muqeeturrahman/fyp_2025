import 'package:Fate/res/assets/assets_icons.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/image_viewer_dialog.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/viewModels/controller/location/location_controller.dart';
import 'package:Fate/viewModels/controller/users_controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final userController = Get.put(UserController());
  final locationController = Get.put(LocationController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Center(
                    child: GestureDetector(
                      onTap: () {
                        showDialog(
                          context: context,
                          barrierDismissible: true,
                          barrierColor: Colors.black87,
                          useSafeArea: true,
                          builder: (BuildContext context) {
                            return ImageViewerDialog(
                              imageUrl: userController.getProfileImagePath(),
                            );
                          },
                        );
                      },
                      child: Container(
                        width: 140.r,
                        height: 140.r,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border:
                                Border.all(color: AppColors.kPrimary, width: 3),
                            boxShadow: const [
                              BoxShadow(
                                  color: AppColors.kPrimaryShadowColor,
                                  blurRadius: 20,
                                  spreadRadius: 1)
                            ],
                            image: DecorationImage(
                                fit: BoxFit.cover,
                                image: userController.getProfileImage())),
                      ),
                    ),
                  ),
                ],
              ),
              Text(
                userController.user.value.user!.profileId!.firstName.toString(),
                style: urbanistFont(fontsize: 24, fontweight: FontWeight.w600),
              ),
              5.verticalSpace,
              Container(
                margin: EdgeInsets.symmetric(horizontal: 20.w),
                alignment: Alignment.center,
                child: Text(
                  userController.user.value.user!.profileId!.address.toString(),
                  textAlign: TextAlign.center,
                  style: urbanistFont(
                    fontsize: 16,
                    fontweight: FontWeight.w400,
                  ),
                ),
              ),
              30.verticalSpace,
              Container(
                margin: const EdgeInsets.symmetric(
                  horizontal: 40,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Row(
                      children: [
                        SvgPicture.asset(AssetsIcons.calenderSvg),
                        10.horizontalSpace,
                        Text(
                          userController.user.value.user!.profileId!.age
                              .toString(),
                          style: urbanistFont(
                              fontsize: 12,
                              fontweight: FontWeight.w400,
                              color: Colors.white),
                        ),
                      ],
                    ),
                    // 34.horizontalSpace,
                    Row(
                      children: [
                        SvgPicture.asset(AssetsIcons.genderSvg),
                        10.horizontalSpace,
                        Text(
                          userController.user.value.user!.profileId!.gender!
                              .capitalizeFirst
                              .toString(),
                          style: urbanistFont(
                            fontsize: 12,
                            fontweight: FontWeight.w400,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    // 34.horizontalSpace,
                    Row(
                      children: [
                        SvgPicture.asset(AssetsIcons.locationSvg),
                        10.horizontalSpace,
                        SizedBox(
                          width: 100,
                          child: Text(
                            userController.user.value.user!.profileId!.address
                                .toString(),
                            overflow: TextOverflow.ellipsis,
                            style: urbanistFont(
                                fontsize: 12,
                                fontweight: FontWeight.w400,
                                color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              20.verticalSpace,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        Text(
                          'Interests',
                          style: urbanistFont(
                            fontsize: 12,
                            fontweight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  10.verticalSpace,
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Wrap(
                      runSpacing: 0,
                      spacing: 10,
                      children: List.generate(
                        userController.user.value.user?.userMood?.moodVibes
                                    ?.length ==
                                null
                            ? 0
                            : userController
                                .user.value.user!.userMood!.moodVibes!.length,
                        (index) {
                          return AppButton(
                            text: userController.user.value.user!.userMood!
                                .moodVibes![index].vibesName
                                .toString(),
                            minWidth: 0,
                            backgroundColor: const Color(0xFF161616),
                            borderColor:
                                const Color.fromARGB(255, 143, 123, 34),
                            verticalMargin: 6,
                            horizontalMargin: 0,
                            // fontWeight: FontWeight.w400,
                          );
                        },
                      ),
                    ),
                  ),
                  20.verticalSpace,
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        Text(
                          'Preferences',
                          style: urbanistFont(
                            fontsize: 12,
                            fontweight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  10.verticalSpace,
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Wrap(
                      runSpacing: 0,
                      spacing: 10,
                      children: List.generate(
                        userController.user.value.user?.userMood?.moodPrefernces
                                    ?.length ==
                                null
                            ? 0
                            : userController.user.value.user!.userMood!
                                .moodPrefernces!.length,
                        (index) {
                          return AppButton(
                            text: userController.user.value.user!.userMood!
                                .moodPrefernces![index].prefenceName
                                .toString(),
                            minWidth: 0,
                            backgroundColor: const Color(0xFF161616),
                            borderColor:
                                const Color.fromARGB(255, 143, 123, 34),
                            verticalMargin: 6,
                            horizontalMargin: 0,
                            // fontWeight: FontWeight.w400,
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

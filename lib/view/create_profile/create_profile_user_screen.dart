import 'dart:io';

import 'package:Fate/res/assets/assets_icons.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/app_input.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/view/login/login_view.dart';
import 'package:Fate/viewModels/controller/create_profile/create_user_profile_controller.dart';
import 'package:Fate/viewModels/controller/location/location_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../viewModels/form_validator/user_profile_validator.dart';

class CreateProfileUserScreen extends StatefulWidget {
  const CreateProfileUserScreen({super.key});

  @override
  State<CreateProfileUserScreen> createState() =>
      _CreateProfileUserScreenState();
}

class _CreateProfileUserScreenState extends State<CreateProfileUserScreen> {
  final createProfileController = Get.put(CreateUserProfileController());
  final locationController = Get.put(LocationController());
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, dynamic) {
        Get.off(() => const LoginScreen());
      },
      child: BgWidget(
        children: SafeArea(
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: Center(
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      Text(
                        'Create Profile',
                        style: urbanistFont(
                          color: const Color(0xffFFFFFF),
                          fontsize: 30,
                          fontweight: FontWeight.w700,
                        ),
                      ),
                      16.verticalSpace,
                      Text(
                        'Enter your personal information',
                        style: urbanistFont(
                          color: const Color(0xffFFFFFF),
                          fontsize: 20,
                          fontweight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      Obx(() {
                        return Stack(
                          alignment: Alignment.center,
                          clipBehavior: Clip.none,
                          children: [
                            GestureDetector(
                              onTap: () {
                                createProfileController.getImages();
                              },
                              child: Container(
                                width: 140.r,
                                height: 140.r,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: AppColors.kPrimary, width: 3),
                                  boxShadow: const [
                                    BoxShadow(
                                        color: AppColors.kPrimaryShadowColor,
                                        blurRadius: 20,
                                        spreadRadius: 1)
                                  ],
                                  image:
                                      createProfileController.file.value.path ==
                                              ""
                                          ? const DecorationImage(
                                              fit: BoxFit.cover,
                                              image: AssetImage(
                                                  'assets/profileImage.jpg'))
                                          : DecorationImage(
                                              fit: BoxFit.cover,
                                              image: FileImage(File(
                                                  createProfileController
                                                      .file.value.path
                                                      .toString()))),
                                ),
                              ),
                            ),
                            Positioned(
                              right: -5,
                              bottom: -5,
                              child: GestureDetector(
                                onTap: () {
                                  createProfileController.getImages(
                                      oepnCamera: true);
                                },
                                child: Image.asset(
                                  'assets/imageonavatar.png', // Replace with your image path
                                  width: 50,
                                  height: 50,
                                ),
                              ),
                            ),
                          ],
                        );
                      }),
                      AppInput(
                        controller:
                            createProfileController.firstNameController.value,
                        placeHolder: "Kevin Marin",
                        label: 'First Name',
                        validator: validateFirstNameField,
                      ),
                      AppInput(
                        controller: createProfileController
                            .lastNamepasswordController.value,
                        placeHolder: "Kevin Marin",
                        label: 'Last Name',
                        validator: validateLastNameField,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 0.4.sw,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Age',
                                  style: urbanistFont(
                                    fontsize: 14,
                                    fontweight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                TextFormField(
                                    validator: (value) => validateAgeField(
                                        value, createProfileController),
                                    autovalidateMode:
                                        AutovalidateMode.onUserInteraction,
                                    controller: createProfileController
                                        .ageController.value,
                                    keyboardType: TextInputType.number,
                                    style: const TextStyle(color: Colors.white),
                                    decoration: InputDecoration(
                                      hintText: "23",
                                      hintStyle: urbanistFont(
                                          color: const Color(0xFFCACACA),
                                          fontweight: FontWeight.w400),
                                      filled: true,
                                      fillColor: const Color(0xFF161616),
                                      errorBorder: OutlineInputBorder(
                                        borderSide:
                                            const BorderSide(color: Colors.red),
                                        borderRadius: BorderRadius.circular(
                                          25.r,
                                        ),
                                      ),
                                      focusedErrorBorder: OutlineInputBorder(
                                        borderSide:
                                            const BorderSide(color: Colors.red),
                                        borderRadius: BorderRadius.circular(
                                          25.r,
                                        ),
                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: const BorderSide(
                                            color: Color(0xFF947700)),
                                        borderRadius: BorderRadius.circular(
                                          25.r,
                                        ),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: const BorderSide(
                                          color: Color(0xFF947700),
                                        ),
                                        borderRadius: BorderRadius.circular(
                                          25.r,
                                        ),
                                      ),
                                    )),
                              ],
                            ),
                          ),
                          const SizedBox(width: 20),
                          SizedBox(
                            width: 0.4.sw,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Gender',
                                  style: urbanistFont(
                                    fontsize: 14,
                                    fontweight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Obx(() {
                                  return Padding(
                                    padding: EdgeInsets.only(
                                        bottom: createProfileController
                                                .padActive.value
                                            ? 25.h
                                            : 0),
                                    child: DropdownButtonFormField<String>(
                                      validator: validateGenderField,
                                      autovalidateMode:
                                          AutovalidateMode.onUserInteraction,
                                      value: createProfileController
                                          .genderController.value.text,
                                      dropdownColor: const Color(0xFF161616),
                                      decoration: InputDecoration(
                                        filled: true,
                                        fillColor: const Color(0xFF161616),
                                        border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: const BorderSide(
                                              color: Color(0xFF947700)),
                                          borderRadius: BorderRadius.circular(
                                            25.r,
                                          ),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: const BorderSide(
                                            color: Color(0xFF947700),
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            25.r,
                                          ),
                                        ),
                                      ),
                                      items: ['male', 'female']
                                          .map((String value) {
                                        return DropdownMenuItem<String>(
                                          value: value,
                                          child: Text(
                                            value,
                                            style: const TextStyle(
                                                color: Colors.white),
                                          ),
                                        );
                                      }).toList(),
                                      onChanged: (newValue) {
                                        createProfileController.genderController
                                            .value.text = newValue!;
                                      },
                                    ),
                                  );
                                }),
                              ],
                            ),
                          ),
                        ],
                      ),
                      20.verticalSpace,
                      AppInput(
                        placeHolder: "Tap on icon to set location",
                        label: 'Location',
                        validator: validateLocationField,
                        controller:
                            createProfileController.locationController.value,
                        postfixIcon: GestureDetector(
                          onTap: () async {
                            createProfileController.latitude.value =
                                locationController.latitude.value;
                            createProfileController.longitude.value =
                                locationController.longitude.value;
                            createProfileController
                                    .locationController.value.text =
                                await locationController.getAddressFromLatLng(
                                    locationController.latitude.value,
                                    locationController.longitude.value);
                          },
                          child: Transform.scale(
                            scale: 0.5,
                            child: SvgPicture.asset(
                              AssetsIcons.locationSvg,
                            ),
                          ),
                        ),
                      ),
                      Obx(() {
                        return !createProfileController.loading.value
                            ? GestureDetector(
                                onTap: () {
                                  if (_formKey.currentState!.validate()) {
                                    if (createProfileController
                                            .file.value.path !=
                                        "") {
                                      createProfileController.createProfile();
                                    } else {
                                      Utils.snackBar("Create Profile",
                                          "Profile Image is Required");
                                    }
                                  }
                                },
                                child: const AppButton(
                                  text: 'Next',
                                  backgroundColor: Color(0xffFFCE00),
                                  textColor: Colors.black,
                                ),
                              )
                            : const Center(
                                child: CircularProgressIndicator(
                                  color: AppColors.kPrimary,
                                ),
                              );
                      }),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

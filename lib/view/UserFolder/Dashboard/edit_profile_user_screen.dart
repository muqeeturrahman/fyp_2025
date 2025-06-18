import 'package:Fate/res/assets/assets_icons.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/app_input.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/viewModels/controller/edit_profile/edit_user_profile_controller.dart';
import 'package:Fate/viewModels/controller/location/location_controller.dart';
import 'package:Fate/viewModels/controller/users_controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../viewModels/form_validator/user_profile_validator.dart';

class EditProfileUserScreen extends StatefulWidget {
  const EditProfileUserScreen({super.key});

  @override
  State<EditProfileUserScreen> createState() => _EditProfileUserScreenState();
}

class _EditProfileUserScreenState extends State<EditProfileUserScreen> {
  final userController = Get.put(UserController());
  final editUserController = Get.put(EditUserProfileController());
  final locationController = Get.put(LocationController());
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    editUserController.setDataFromOtherController(userController);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BgWidget(
      children: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            centerTitle: true,
            title: Text(
              'Edit Profile',
              style: urbanistFont(fontsize: 24, fontweight: FontWeight.w600),
            ),
            backgroundColor: Colors.transparent,
            leading: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Image.asset('assets/backbutton.png')),
          ),
          body: Center(
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      clipBehavior: Clip.none,
                      children: [
                        Obx(() {
                          return GestureDetector(
                            onTap: () {
                              editUserController.getImages();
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
                                  image: DecorationImage(
                                      fit: BoxFit.cover,
                                      image: editUserController
                                          .getProfileImage())),
                            ),
                          );
                        }),
                        Positioned(
                          right: -5,
                          bottom: -5,
                          child: GestureDetector(
                            onTap: () {
                              editUserController.getImages(oepnCamera: true);
                            },
                            child: Image.asset(
                              'assets/imageonavatar.png', // Replace with your image path
                              width: 50,
                              height: 50,
                            ),
                          ),
                        ),
                      ],
                    ),
                    AppInput(
                      placeHolder: "Kevin Marin",
                      label: 'First Name',
                      controller: editUserController.firstNameController.value,
                      validator: validateFirstNameField,
                    ),
                    AppInput(
                      placeHolder: "Kevin Marin",
                      label: 'Last Name',
                      controller:
                          editUserController.lastNamepasswordController.value,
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
                                  color: const Color(0xffFFFFFF),
                                  fontsize: 16,
                                  fontweight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 5),
                              TextFormField(
                                  validator: validateEditAgeField,
                                  controller:
                                      editUserController.ageController.value,
                                  keyboardType: TextInputType.number,
                                  style: const TextStyle(color: Colors.white),
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: const Color(0xFF161616),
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
                                  color: const Color(0xffFFFFFF),
                                  fontsize: 16,
                                  fontweight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 5),
                              DropdownButtonFormField<String>(
                                validator: validateEditAgeField,
                                autovalidateMode:
                                    AutovalidateMode.onUserInteraction,
                                value: editUserController.genderController.value
                                    .text.capitalizeFirst,
                                dropdownColor: const Color(0xFF161616),
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: const Color(0xFF161616),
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
                                ),
                                items: ['Male', 'Female'].map((String value) {
                                  return DropdownMenuItem<String>(
                                    value: value,
                                    child: Text(
                                      value,
                                      style:
                                          const TextStyle(color: Colors.white),
                                    ),
                                  );
                                }).toList(),
                                onChanged: (newValue) {
                                  setState(() {
                                    editUserController.genderController.value
                                        .text = newValue!;
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    15.verticalSpace,
                    AppInput(
                      placeHolder: "Tap on icon to set location",
                      label: 'Location',
                      controller: editUserController.locationController.value,
                      postfixIcon: GestureDetector(
                        onTap: () async {
                          editUserController.latitude.value =
                              locationController.latitude.value;
                          editUserController.longitude.value =
                              locationController.longitude.value;
                          editUserController.locationController.value.text =
                              await locationController.getAddressFromLatLng(
                                  locationController.latitude.value,
                                  locationController.longitude.value);
                        },
                        child: Transform.scale(
                            scale: 0.5,
                            child: SvgPicture.asset(
                              AssetsIcons.locationSvg,
                            )),
                      ),
                      validator: validateLocationField,
                    ),
                    Obx(() {
                      return GestureDetector(
                        onTap: () {
                          editUserController.updateProfile();
                        },
                        child: AppButton(
                          text: 'Next',
                          backgroundColor: Color(0xffFFCE00),
                          textColor: Colors.black,
                          buttonLoader: editUserController.loading.value,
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
    );
  }
}

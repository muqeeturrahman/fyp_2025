import 'package:Fate/res/assets/assets_icons.dart';
import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/app_input.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/res/components/custom_box_images.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/viewModels/controller/edit_profile/edit_vendor_profile_controller.dart';
import 'package:Fate/viewModels/controller/location/location_controller.dart';
import 'package:Fate/viewModels/controller/users_controllers/vendor_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

import '../../../viewModels/form_validator/vendor_profile_validator.dart';

class EditProfileVendorScreen extends StatefulWidget {
  const EditProfileVendorScreen({super.key});

  @override
  State<EditProfileVendorScreen> createState() =>
      _EditProfileVendorScreenState();
}

class _EditProfileVendorScreenState extends State<EditProfileVendorScreen> {
  final vendorController = Get.put(VendorController());
  final editVendorController = Get.put(EditVendorProfileController());
  final locationController = Get.put(LocationController());
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    editVendorController.setDataFromOtherController(vendorController);
    editVendorController.getCategories();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BgWidget(
      children: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0.0,
            leading: GestureDetector(
                onTap: () {
                  Get.back();
                },
                child: Image.asset(AssetsImages.backbutton)),
          ),
          body: Center(
            child: GestureDetector(
              onTap: () {
                FocusScope.of(context).unfocus();
              },
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      Text(
                        'Edit Profile',
                        style: urbanistFont(
                            color: const Color(0xffFFFFFF),
                            fontsize: 30,
                            fontweight: FontWeight.w700),
                      ),
                      16.verticalSpace,
                      Text(
                        'Enter your personal information',
                        style: urbanistFont(
                            color: const Color(0xffFFFFFF),
                            fontsize: 20,
                            fontweight: FontWeight.w500),
                        textAlign: TextAlign.center,
                      ),
                      Stack(
                        alignment: Alignment.center,
                        clipBehavior: Clip.none,
                        children: [
                          Obx(() {
                            return GestureDetector(
                              onTap: () {
                                editVendorController.getImages();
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
                                        image: editVendorController
                                            .getProfileImage())),
                              ),
                            );
                          }),
                          Positioned(
                            right: -5,
                            bottom: -5,
                            child: GestureDetector(
                              onTap: () {
                                editVendorController.getImages(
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
                      ),
                      AppInput(
                        placeHolder: "Business name",
                        label: 'Name of the Business',
                        controller:
                            editVendorController.businessNameController.value,
                        validator: validateBusinessNameField,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: Text(
                                'Business category',
                                style: urbanistFont(
                                  color: const Color(0xffFFFFFF),
                                  fontsize: 14,
                                  fontweight: FontWeight.w500,
                                ),
                              ),
                            ),
                            const SizedBox(height: 5),
                            Obx(() {
                              return DropdownButtonFormField<dynamic>(
                                validator: validateBusinessCategoryField,
                                autovalidateMode:
                                    AutovalidateMode.onUserInteraction,
                                icon:
                                    !editVendorController.dropDownLoading.value
                                        ? const Icon(
                                            Icons.keyboard_arrow_down_outlined,
                                            color: Colors.white,
                                          )
                                        : const SizedBox(
                                            width: 20,
                                            height: 20,
                                            child: CircularProgressIndicator(
                                              color: AppColors.kPrimary,
                                              strokeWidth: 1,
                                            )),
                                value: editVendorController
                                    .categoryController.value.text,
                                hint: Text("Resturant",
                                    style: urbanistFont(
                                        color: const Color(0xFFBDBDBD),
                                        fontweight: FontWeight.w400)),
                                dropdownColor: const Color(0xFF161616),
                                decoration: InputDecoration(
                                  enabled: !editVendorController
                                          .dropDownLoading.value
                                      ? true
                                      : false,
                                  contentPadding: const EdgeInsets.all(20),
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
                                  disabledBorder: OutlineInputBorder(
                                    borderSide: const BorderSide(
                                      color: Color(0xFF947700),
                                    ),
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
                                items: editVendorController.dropdownItems
                                    .map((dynamic value) {
                                  return DropdownMenuItem<dynamic>(
                                    value: value["categoryName"],
                                    child: Text(
                                      value["categoryName"],
                                      style:
                                          const TextStyle(color: Colors.white),
                                    ),
                                  );
                                }).toList(),
                                onChanged: (newValue) {
                                  editVendorController.categoryController.value
                                      .text = newValue!;
                                },
                              );
                            }),
                          ],
                        ),
                      ),
                      20.verticalSpace,
                      AppInput(
                        placeHolder: "Add description",
                        label: 'Description',
                        maxLines: 5,
                        controller:
                            editVendorController.descriptionController.value,
                        validator: validateDescriptionField,
                      ),
                      AppInput(
                        placeHolder: "Tap on icon to set location",
                        label: 'Location',
                        showPasswordIcon: false,
                        controller:
                            editVendorController.locationController.value,
                        postfixIcon: GestureDetector(
                          onTap: () async {
                            editVendorController.latitude.value =
                                locationController.latitude.value;
                            editVendorController.longitude.value =
                                locationController.longitude.value;
                            editVendorController.locationController.value.text =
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
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(left: 8),
                                    child: Text(
                                      'Availability',
                                      style: urbanistFont(
                                        color: Colors.white,
                                        fontsize: 14,
                                        fontweight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  TextFormField(
                                    onTap: () => Utils.selectTime(
                                      context,
                                      editVendorController
                                          .openTimeController.value,
                                      initialEntryMode:
                                          TimePickerEntryMode.input,
                                      previousTimeValidation: false,
                                    ),
                                    validator: validateOpenTimeField,
                                    controller: editVendorController
                                        .openTimeController.value,
                                    readOnly: true,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14.sp,
                                    ),
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor: const Color(0xFF161616),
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
                                      errorBorder: OutlineInputBorder(
                                        borderSide:
                                            const BorderSide(color: Colors.red),
                                        borderRadius: BorderRadius.circular(
                                          25.r,
                                        ),
                                      ),
                                      hintText: 'Open time',
                                      hintStyle: urbanistFont(
                                          color: const Color(0xFFBDBDBD),
                                          fontweight: FontWeight.w400),
                                      suffixIcon: GestureDetector(
                                        onTap: () => Utils.selectTime(
                                          context,
                                          editVendorController
                                              .openTimeController.value,
                                          initialEntryMode:
                                              TimePickerEntryMode.input,
                                          previousTimeValidation: false,
                                        ),
                                        child: const Icon(
                                          FontAwesomeIcons.clock,
                                          color: Colors.white,
                                        ),
                                      ),
                                      border: const OutlineInputBorder(),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    '',
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600),
                                  ),
                                  const SizedBox(height: 8),
                                  TextFormField(
                                    onTap: () => Utils.selectTime(
                                      context,
                                      editVendorController
                                          .closeTimeController.value,
                                      initialEntryMode:
                                          TimePickerEntryMode.input,
                                      previousTimeValidation: false,
                                    ),
                                    validator: validateCloseTimeField,
                                    controller: editVendorController
                                        .closeTimeController.value,
                                    readOnly: true,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14.sp,
                                    ),
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor: const Color(0xFF161616),
                                      labelStyle: urbanistFont(
                                          color: const Color(0xFFBDBDBD),
                                          fontweight: FontWeight.w400),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: const BorderSide(
                                            color: Color(0xFF947700)),
                                        borderRadius: BorderRadius.circular(
                                          25.r,
                                        ),
                                      ),
                                      errorBorder: OutlineInputBorder(
                                        borderSide:
                                            const BorderSide(color: Colors.red),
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
                                      hintText: 'Close time',
                                      hintStyle: urbanistFont(
                                          color: const Color(0xFFBDBDBD),
                                          fontweight: FontWeight.w400),
                                      suffixIcon: GestureDetector(
                                        onTap: () => Utils.selectTime(
                                          context,
                                          editVendorController
                                              .closeTimeController.value,
                                          initialEntryMode:
                                              TimePickerEntryMode.input,
                                          previousTimeValidation: false,
                                        ),
                                        child: const Icon(
                                          FontAwesomeIcons.clock,
                                          color: Colors.white,
                                        ), // Replace with your clock image asset path
                                      ),
                                      border: const OutlineInputBorder(),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          editVendorController.getMultipleImages();
                        },
                        child: const AppButton(
                          text: 'Upload image',
                          backgroundColor: Colors.black,
                          textColor: Colors.white,
                          borderColor: Colors.white,
                        ),
                      ),
                      30.verticalSpace,
                      Obx(() {
                        return SizedBox(
                          width: 1.sw,
                          height:
                              editVendorController.fileList.isEmpty ? 0 : 90,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            shrinkWrap: true,
                            itemCount: editVendorController.fileList.length,
                            itemBuilder: (context, index) {
                              return CustomImagesBox(
                                imageType: editVendorController.fileList[index]
                                    ["type"],
                                path: editVendorController.fileList[index]
                                    ["path"],
                                onRemove: () {
                                  editVendorController.removeImage(index);
                                },
                              );
                            },
                          ),
                        );
                      }),
                      30.verticalSpace,
                      Obx(
                        () {
                          return !editVendorController.loading.value
                              ? GestureDetector(
                                  onTap: () {
                                    if (_formKey.currentState!.validate()) {
                                      if (editVendorController
                                              .fileList.length <=
                                          10) {
                                        editVendorController
                                            .updateVendorProfile();
                                      } else {
                                        Utils.snackBar(
                                            "Portfolio limit reached",
                                            "Maximum of 10 portfolio items allowed.");
                                      }
                                    }
                                  },
                                  child: const AppButton(
                                    text: 'Update',
                                    backgroundColor: Colors.amber,
                                    textColor: AppColors.blackColor,
                                  ),
                                )
                              : const Center(
                                  child: CircularProgressIndicator(
                                    color: AppColors.kPrimary,
                                  ),
                                );
                        },
                      ),
                      10.verticalSpace,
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

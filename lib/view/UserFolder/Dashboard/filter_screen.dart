import 'package:Fate/res/assets/assets_icons.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/app_input.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/viewModels/controller/users_controllers/home/user_home_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

import '../../../viewModels/form_validator/filter_validator.dart';

class FilterScreen extends StatefulWidget {
  final UserHomeController controller;
  const FilterScreen({super.key, required this.controller});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  @override
  void dispose() {
    widget.controller.clearFields();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BgWidget(
      children: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: Colors.transparent,
            leading: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Image.asset('assets/backbutton.png')),
            title: Text(
              'Filter Search',
              style: urbanistFont(fontsize: 24, fontweight: FontWeight.w600),
            ),
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        'Category',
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
                        validator: validateCategoryField,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        icon: !widget.controller.categoryLoading.value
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
                        hint: Text("Activity",
                            style: urbanistFont(
                                color: const Color(0xFFBDBDBD),
                                fontweight: FontWeight.w400)),
                        dropdownColor: const Color(0xFF161616),
                        decoration: InputDecoration(
                          enabled: !widget.controller.categoryLoading.value
                              ? true
                              : false,
                          contentPadding: const EdgeInsets.all(20),
                          filled: true,
                          fillColor: AppColors.inputBgColor,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide:
                                const BorderSide(color: Color(0xFF947700)),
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
                          errorBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Colors.red,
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
                        items: widget.controller.chooseCategory
                            .map((dynamic value) {
                          return DropdownMenuItem<dynamic>(
                            value: value["categoryName"],
                            child: Text(
                              value["categoryName"],
                              style: const TextStyle(color: Colors.white),
                            ),
                          );
                        }).toList(),
                        onChanged: (newValue) {
                          widget.controller.categoryController.value.text =
                              newValue!;
                        },
                      );
                    }),
                  ],
                ),
              ),
              10.verticalSpace,
              AppInput(
                placeHolder: 'Canada',
                label: 'Location',
                postfixIcon: Transform.scale(
                    scale: 0.5,
                    child: SvgPicture.asset(
                      AssetsIcons.locationSvg,
                    )),
                controller: widget.controller.addressController.value,
              ),
              Obx(() {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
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
                            GestureDetector(
                              onTap: () {
                                widget.controller.changeStatus("opened");
                              },
                              child: Container(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 20),
                                decoration: BoxDecoration(
                                  color: AppColors.inputBgColor,
                                  border: Border.all(
                                    color: const Color(0xFF947700),
                                  ),
                                  borderRadius: BorderRadius.circular(
                                    25.r,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    CircleAvatar(
                                        radius: 6,
                                        backgroundColor: widget.controller
                                                    .statusController.value ==
                                                "opened"
                                            ? Colors.amber
                                            : Colors.red),
                                    20.horizontalSpace,
                                    Text(
                                      "Open",
                                      style: urbanistFont(
                                        color: Colors.white,
                                        fontsize: 14,
                                        fontweight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '',
                              style: urbanistFont(
                                color: Colors.white,
                                fontsize: 14,
                                fontweight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 8),
                            GestureDetector(
                              onTap: () {
                                widget.controller.changeStatus("closed");
                              },
                              child: Container(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 20),
                                decoration: BoxDecoration(
                                  color: AppColors.inputBgColor,
                                  border: Border.all(
                                    color: const Color(0xFF947700),
                                  ),
                                  borderRadius: BorderRadius.circular(
                                    25.r,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    CircleAvatar(
                                        radius: 6,
                                        backgroundColor: widget.controller
                                                    .statusController.value ==
                                                "opened"
                                            ? Colors.red
                                            : Colors.amber),
                                    20.horizontalSpace,
                                    Text(
                                      "Closed",
                                      style: urbanistFont(
                                        color: Colors.white,
                                        fontsize: 14,
                                        fontweight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }),
              20.verticalSpace,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        'Rating',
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
                        validator: validateRatingField,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        icon: const Icon(
                          Icons.keyboard_arrow_down_outlined,
                          color: Colors.white,
                        ),
                        hint: Text("1+ratings",
                            style: urbanistFont(
                                color: const Color(0xFFBDBDBD),
                                fontweight: FontWeight.w400)),
                        dropdownColor: const Color(0xFF161616),
                        decoration: InputDecoration(
                          enabled: !widget.controller.categoryLoading.value
                              ? true
                              : false,
                          contentPadding: const EdgeInsets.all(20),
                          filled: true,
                          fillColor: AppColors.inputBgColor,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide:
                                const BorderSide(color: Color(0xFF947700)),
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
                          errorBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Colors.red,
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
                        items: widget.controller.ratings.map((dynamic value) {
                          return DropdownMenuItem<dynamic>(
                            value: value,
                            child: Text(
                              value.toString(),
                              style: const TextStyle(color: Colors.white),
                            ),
                          );
                        }).toList(),
                        onChanged: (newValue) {
                          widget.controller.ratingController.value.text =
                              newValue.toString();
                        },
                      );
                    }),
                  ],
                ),
              ),
              15.verticalSpace,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Open Time',
                            style: urbanistFont(
                              color: Colors.white,
                              fontsize: 14,
                              fontweight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            onTap: () => Utils.selectTime(
                              context,
                              widget.controller.startTimeController.value,
                              previousTimeValidation: false,
                              initialEntryMode: TimePickerEntryMode.input,
                            ),
                            controller:
                                widget.controller.startTimeController.value,
                            readOnly: true,
                            style: urbanistFont(
                                color: const Color(0xFFBDBDBD),
                                fontweight: FontWeight.w400),
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: AppColors.inputBgColor,
                              labelStyle: urbanistFont(
                                  color: const Color(0xFFBDBDBD),
                                  fontweight: FontWeight.w400),
                              focusedBorder: OutlineInputBorder(
                                borderSide:
                                    const BorderSide(color: Color(0xFF947700)),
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
                              hintText: '4:18 PM',
                              hintStyle: urbanistFont(
                                  color: const Color(0xFFBDBDBD),
                                  fontweight: FontWeight.w400),
                              suffixIcon: GestureDetector(
                                onTap: () => Utils.selectTime(
                                  context,
                                  widget.controller.startTimeController.value,
                                  previousTimeValidation: false,
                                  initialEntryMode: TimePickerEntryMode.input,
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
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Close Time',
                            style: urbanistFont(
                              color: Colors.white,
                              fontsize: 14,
                              fontweight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            onTap: () => Utils.selectTime(
                              context,
                              widget.controller.endTimeController.value,
                              previousTimeValidation: false,
                              initialEntryMode: TimePickerEntryMode.input,
                            ),
                            controller:
                                widget.controller.endTimeController.value,
                            readOnly: true,
                            style: urbanistFont(
                                color: const Color(0xFFBDBDBD),
                                fontweight: FontWeight.w400),
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: AppColors.inputBgColor,
                              labelStyle: urbanistFont(
                                  color: const Color(0xFFBDBDBD),
                                  fontweight: FontWeight.w400),
                              focusedBorder: OutlineInputBorder(
                                borderSide:
                                    const BorderSide(color: Color(0xFF947700)),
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
                              hintText: '5:18 PM',
                              hintStyle: urbanistFont(
                                  color: const Color(0xFFBDBDBD),
                                  fontweight: FontWeight.w400),
                              suffixIcon: GestureDetector(
                                onTap: () => Utils.selectTime(
                                  context,
                                  widget.controller.endTimeController.value,
                                  previousTimeValidation: false,
                                  initialEntryMode: TimePickerEntryMode.input,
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
              30.verticalSpace,
              Obx(() {
                return AppButton(
                  text: 'Update',
                  textColor: Colors.black,
                  backgroundColor: Colors.amber,
                  onPress: () {
                    widget.controller.getFilteredServices();
                  },
                  buttonLoader: widget.controller.searchLoading.value,
                );
              })
            ],
          ),
        ),
      ),
    );
  }
}

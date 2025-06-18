import 'package:Fate/res/assets/assets_icons.dart';
import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/app_input.dart';
import 'package:Fate/res/components/bdwidget2.dart';
import 'package:Fate/res/components/custom_box_images.dart';
import 'package:Fate/res/components/shimmer_placeholders/vibes_shimmer_widget.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/viewModels/controller/location/location_controller.dart';
import 'package:Fate/viewModels/controller/prefence_controller/prefence_controller.dart';
import 'package:Fate/viewModels/controller/vendor_controller/service/update_service/update_service_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

import '../../../viewModels/form_validator/service_validator.dart';

class EditServicesScreen extends StatefulWidget {
  final dynamic data;
  final int index;

  const EditServicesScreen(
      {super.key, required this.data, required this.index});

  @override
  State<EditServicesScreen> createState() => _EditServicesScreenState();
}

class _EditServicesScreenState extends State<EditServicesScreen> {
  final updateServiceController = Get.put(UpdateServiceController());
  final locationController = Get.put(LocationController());
  final prefenceController = Get.put(PrefenceController());

  @override
  void initState() {
    Future.delayed(Duration.zero, () {
      updateServiceController.getCategories();
      prefenceController.getVibesAndPreferences();
    });
    updateServiceController.setData(
        widget.data, widget.index, prefenceController);
    super.initState();
  }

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
                  navigator!.pop(context);
                },
                child: Image.asset(AssetsImages.backbutton)),
            title: Text(
              'Edit Service',
              style: urbanistFont(fontsize: 24, fontweight: FontWeight.w600),
            ),
          ),
          body: Center(
            child: GestureDetector(
              onTap: () {
                FocusScope.of(context).unfocus();
              },
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    AppInput(
                      placeHolder: "Enter Event Title",
                      label: 'Event title',
                      controller: updateServiceController.titleController.value,
                      validator: validateTitleField,
                    ),
                    5.verticalSpace,
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Text(
                              'Type of activity',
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
                              validator: validateActivityTypeField,
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
                              icon:
                                  !updateServiceController.dropDownLoading.value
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
                              value: updateServiceController
                                  .activityTypeController.value.text,
                              hint: Text("Resturant",
                                  style: urbanistFont(
                                      color: const Color(0xFFBDBDBD),
                                      fontweight: FontWeight.w400)),
                              dropdownColor: const Color(0xFF161616),
                              decoration: InputDecoration(
                                enabled: !updateServiceController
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
                              items: updateServiceController.dropdownItems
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
                                updateServiceController.activityTypeController
                                    .value.text = newValue!;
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
                      maxLenght: 1000,
                      controller:
                          updateServiceController.descriptionController.value,
                      focusNode: updateServiceController.descriptionNode,
                      validator: validateDescriptionField,
                    ),
                    AppInput(
                      placeHolder: "Adress line",
                      label: 'Location',
                      postfixIcon: GestureDetector(
                        onTap: () async {
                          updateServiceController.latitude.value =
                              locationController.latitude.value;
                          updateServiceController.longitude.value =
                              locationController.longitude.value;
                          updateServiceController
                                  .locationController.value.text =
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
                      showPasswordIcon: false,
                      controller:
                          updateServiceController.locationController.value,
                    ),
                    Row(
                      children: [
                        20.horizontalSpace,
                        Expanded(
                          child: AppInput(
                            onTap: () {
                              Utils.selectTime(
                                context,
                                updateServiceController
                                    .openTimeController.value,
                                initialEntryMode: TimePickerEntryMode.input,
                                previousTimeValidation: false,
                              );
                            },
                            controller: updateServiceController
                                .openTimeController.value,
                            placeHolder: 'Open time',
                            readOnly: true,

                            postfixIcon: GestureDetector(
                              onTap: () {
                                Utils.selectTime(
                                  context,
                                  updateServiceController
                                      .openTimeController.value,
                                  initialEntryMode: TimePickerEntryMode.input,
                                  previousTimeValidation: false,
                                );
                              },
                              child: const Icon(
                                FontAwesomeIcons.clock,
                                color: AppColors.whiteColor,
                              ),
                            ),
                            // inputWidth: 180,
                            horizontalMargin: 0,

                            label: 'Availability',
                            validator: validateOpenTimeField,
                          ),
                        ),
                        10.horizontalSpace,
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 20),
                            child: AppInput(
                              onTap: () {
                                Utils.selectTime(
                                  context,
                                  updateServiceController
                                      .closeTimeController.value,
                                  initialEntryMode: TimePickerEntryMode.input,
                                  previousTimeValidation: false,
                                );
                              },
                              readOnly: true,
                              controller: updateServiceController
                                  .closeTimeController.value,
                              placeHolder: 'Close time',

                              postfixIcon: GestureDetector(
                                onTap: () {
                                  Utils.selectTime(
                                    context,
                                    updateServiceController
                                        .closeTimeController.value,
                                    initialEntryMode: TimePickerEntryMode.input,
                                    previousTimeValidation: false,
                                  );
                                },
                                child: const Icon(
                                  FontAwesomeIcons.clock,
                                  color: AppColors.whiteColor,
                                ),
                              ),
                              // inputWidth: 170,
                              horizontalMargin: 0,
                              validator: validateCloseTimeField,
                            ),
                          ),
                        ),
                        20.horizontalSpace,
                      ],
                    ),
                    AppInput(
                      placeHolder: 'Pricing',
                      label: 'Budget',
                      controller:
                          updateServiceController.budgetController.value,
                      keyboardType: TextInputType.number,
                      validator: validatePricingField,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Set Your Vibes',
                            style: urbanistFont(
                              fontsize: 16,
                              fontweight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          10.verticalSpace,
                          Obx(() {
                            return !prefenceController.loadingVibesAndPre.value
                                ? Wrap(
                                    children: List.generate(
                                      prefenceController.vibedata.length,
                                      (index) {
                                        return GestureDetector(
                                          onTap: () {
                                            prefenceController
                                                .selectVibeToggle(index);
                                          },
                                          child: Container(
                                            margin: const EdgeInsets.only(
                                                right: 10),
                                            child: AppButton(
                                              text: prefenceController
                                                  .vibedata[index]['vibesName']
                                                  .toString()
                                                  .capitalize!,
                                              minWidth: 0,
                                              backgroundColor:
                                                  prefenceController
                                                          .selectVibeData
                                                          .contains(
                                                              prefenceController
                                                                      .vibedata[
                                                                  index]['_id'])
                                                      ? Colors.amber
                                                      : Colors.transparent,
                                              borderColor: const Color.fromARGB(
                                                  255, 143, 123, 34),
                                              verticalMargin: 6,
                                              horizontalMargin: 0,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  )
                                : VibesShimmerWidget();
                          }),
                          30.verticalSpace,
                          Text(
                            'Select the participants',
                            style: urbanistFont(
                              fontsize: 16,
                              fontweight: FontWeight.w700,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          10.verticalSpace,
                          SizedBox(
                            height: 30,
                            child: ListView.builder(
                              itemCount:
                                  prefenceController.groupSizeData.length,
                              shrinkWrap: true,
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                return GestureDetector(
                                  onTap: () {
                                    prefenceController
                                            .groupSizeSelectedTab.value =
                                        prefenceController.groupSizeData[index]
                                                ['title']
                                            .toString()
                                            .toLowerCase();
                                  },
                                  child: Obx(() {
                                    return Container(
                                      margin: const EdgeInsets.only(right: 10),
                                      child: AppButton(
                                        text: prefenceController
                                            .groupSizeData[index]['title'],
                                        minWidth: 80,
                                        backgroundColor: prefenceController
                                                    .groupSizeSelectedTab
                                                    .value ==
                                                prefenceController
                                                    .groupSizeData[index]
                                                        ['title']
                                                    .toString()
                                                    .toLowerCase()
                                            ? Colors.amber
                                            : Colors.transparent,
                                        borderColor: const Color.fromARGB(
                                            255, 143, 123, 34),
                                        verticalMargin: 0,
                                        horizontalMargin: 0,
                                      ),
                                    );
                                  }),
                                );
                              },
                            ),
                          ),
                          30.verticalSpace,
                          Text(
                            'Choose Your Time',
                            style: urbanistFont(
                              color: const Color(0xffFFFFFF),
                              fontsize: 16,
                              fontweight: FontWeight.w700,
                            ),
                          ),
                          10.verticalSpace,
                          SizedBox(
                            height: 30,
                            child: ListView.builder(
                              itemCount: prefenceController.chooseTime.length,
                              shrinkWrap: true,
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                return GestureDetector(
                                  onTap: () {
                                    prefenceController.selectChooseTime.value =
                                        prefenceController.chooseTime[index]
                                                ['title']
                                            .toString()
                                            .toLowerCase();
                                  },
                                  child: Obx(() {
                                    return Container(
                                      margin: const EdgeInsets.only(right: 10),
                                      child: AppButton(
                                        text: prefenceController
                                            .chooseTime[index]['title'],
                                        minWidth: 90,
                                        backgroundColor: prefenceController
                                                    .selectChooseTime.value ==
                                                prefenceController
                                                    .chooseTime[index]['title']
                                                    .toString()
                                                    .toLowerCase()
                                            ? Colors.amber
                                            : Colors.transparent,
                                        borderColor: const Color.fromARGB(
                                            255, 143, 123, 34),
                                        verticalMargin: 0,
                                        horizontalMargin: 0,
                                      ),
                                    );
                                  }),
                                );
                              },
                            ),
                          ),
                          30.verticalSpace,
                          Text(
                            'Choose Your Setting',
                            style: urbanistFont(
                              color: const Color(0xffFFFFFF),
                              fontsize: 16,
                              fontweight: FontWeight.w700,
                            ),
                          ),
                          10.verticalSpace,
                          SizedBox(
                            height: 30,
                            child: ListView.builder(
                              itemCount:
                                  prefenceController.chooseLocation.length,
                              shrinkWrap: true,
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                return GestureDetector(
                                  onTap: () {
                                    prefenceController.selectLocation.value =
                                        prefenceController.chooseLocation[index]
                                                ['title']
                                            .toString()
                                            .toLowerCase();
                                  },
                                  child: Obx(() {
                                    return Container(
                                      margin: const EdgeInsets.only(right: 10),
                                      child: AppButton(
                                        text: prefenceController
                                            .chooseLocation[index]['title'],
                                        minWidth: 90,
                                        backgroundColor: prefenceController
                                                    .selectLocation.value ==
                                                prefenceController
                                                    .chooseLocation[index]
                                                        ['title']
                                                    .toLowerCase()
                                            ? Colors.amber
                                            : Colors.transparent,
                                        borderColor: const Color.fromARGB(
                                            255, 143, 123, 34),
                                        verticalMargin: 6,
                                        horizontalMargin: 0,
                                      ),
                                    );
                                  }),
                                );
                              },
                            ),
                          ),
                          30.verticalSpace,
                          Text(
                            'Set Your Preferences',
                            style: urbanistFont(
                              fontsize: 16,
                              fontweight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          10.verticalSpace,
                          Obx(() {
                            return !prefenceController.loadingVibesAndPre.value
                                ? Wrap(
                                    children: List.generate(
                                      prefenceController.preferencesData.length,
                                      (index) {
                                        return GestureDetector(
                                          onTap: () {
                                            prefenceController
                                                .selectPreferenceToggle(index);
                                          },
                                          child: Container(
                                            margin: const EdgeInsets.only(
                                                right: 10),
                                            child: AppButton(
                                              text: prefenceController
                                                  .preferencesData[index]
                                                      ['prefenceName']
                                                  .toString()
                                                  .capitalize!,
                                              minWidth: 0,
                                              backgroundColor: prefenceController
                                                      .selectPreferencesData
                                                      .contains(prefenceController
                                                              .preferencesData[
                                                          index]['_id'])
                                                  ? Colors.amber
                                                  : Colors.transparent,
                                              borderColor: const Color.fromARGB(
                                                  255, 143, 123, 34),
                                              verticalMargin: 6,
                                              horizontalMargin: 0,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  )
                                : VibesShimmerWidget();
                          }),
                        ],
                      ),
                    ),
                    20.verticalSpace,
                    GestureDetector(
                      onTap: () {
                        updateServiceController.getMultipleImages();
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
                            updateServiceController.fileList.isEmpty ? 0 : 90,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          shrinkWrap: true,
                          itemCount: updateServiceController.fileList.length,
                          itemBuilder: (context, index) {
                            return CustomImagesBox(
                              imageType: updateServiceController.fileList[index]
                                  ["type"],
                              path: updateServiceController.fileList[index]
                                  ["path"],
                              onRemove: () {
                                updateServiceController.removeImage(index);
                              },
                            );
                          },
                        ),
                      );
                    }),
                    30.verticalSpace,
                    Obx(() {
                      return GestureDetector(
                        onTap: () {
                          updateServiceController
                              .updateService(prefenceController);
                        },
                        child: AppButton(
                          text: 'Update',
                          backgroundColor: Colors.amber,
                          textColor: AppColors.blackColor,
                          buttonLoader: updateServiceController.loading.value,
                        ),
                      );
                    }),
                    10.verticalSpace,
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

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
import 'package:Fate/viewModels/controller/vendor_controller/service/create_service/create_service_controller.dart';
import 'package:Fate/viewModels/form_validator/service_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class CreateServiceVendorScreen extends StatefulWidget {
  const CreateServiceVendorScreen({super.key});

  @override
  State<CreateServiceVendorScreen> createState() =>
      _CreateServiceVendorScreenState();
}

class _CreateServiceVendorScreenState extends State<CreateServiceVendorScreen> {
  final _createServiceFormKey = GlobalKey<FormState>();
  final createServiceController = Get.put(CreateServiceController());
  final locationController = Get.put(LocationController());
  final prefenceController = Get.put(PrefenceController());

  TextEditingController startTimeController = TextEditingController();
  TextEditingController endTimeController = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  var images = [];

  pickimages() async {
    final XFile? file = await _picker.pickImage(source: ImageSource.gallery);

    if (file != null) {
      setState(() {
        images.add(file);
      });
    }
  }

  @override
  void initState() {
    createServiceController.getCategories();
    prefenceController.getVibesAndPreferences();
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
              'Create Service',
              style: urbanistFont(fontsize: 24, fontweight: FontWeight.w600),
            ),
          ),
          body: Center(
            child: GestureDetector(
              onTap: () {
                FocusScope.of(context).unfocus();
              },
              child: SingleChildScrollView(
                child: Form(
                  key: _createServiceFormKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppInput(
                        placeHolder: "Enter Activity Title",
                        label: 'Activity title',
                        controller:
                            createServiceController.titleController.value,
                        validator: validateTitleField,
                      ),
                      5.verticalSpace,
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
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
                                icon: !createServiceController
                                        .dropDownLoading.value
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
                                hint: Text("Resturant",
                                    style: urbanistFont(
                                        color: const Color(0xFFBDBDBD),
                                        fontweight: FontWeight.w400)),
                                dropdownColor: const Color(0xFF161616),
                                decoration: InputDecoration(
                                  enabled: !createServiceController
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
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderSide: const BorderSide(
                                      color: Colors.red,
                                    ),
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
                                items: createServiceController.dropdownItems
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
                                  createServiceController.activityTypeController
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
                            createServiceController.descriptionController.value,
                        validator: validateDescriptionField,
                      ),
                      AppInput(
                        placeHolder: "Tap on icon to set location",
                        label: 'Location',
                        showPasswordIcon: false,
                        controller:
                            createServiceController.locationController.value,
                        postfixIcon: GestureDetector(
                          onTap: () async {
                            createServiceController.latitude.value =
                                locationController.latitude.value;
                            createServiceController.longitude.value =
                                locationController.longitude.value;
                            createServiceController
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
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: AppInput(
                                onTap: () {
                                  Utils.selectTime(
                                    context,
                                    createServiceController
                                        .openTimeController.value,
                                    initialEntryMode: TimePickerEntryMode.input,
                                    previousTimeValidation: false,
                                  );
                                },
                                readOnly: true,
                                validator: validateOpenTimeField,
                                controller: createServiceController
                                    .openTimeController.value,
                                placeHolder: 'Open time',
                                horizontalMargin: 0,
                                postfixIcon: GestureDetector(
                                  onTap: () {
                                    Utils.selectTime(
                                      context,
                                      createServiceController
                                          .openTimeController.value,
                                      initialEntryMode:
                                          TimePickerEntryMode.input,
                                      previousTimeValidation: false,
                                    );
                                  },
                                  child: const Icon(
                                    FontAwesomeIcons.clock,
                                    color: AppColors.whiteColor,
                                  ),
                                ),
                                inputWidth: 175,
                                label: 'Availability',
                              ),
                            ),
                            10.horizontalSpace,
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.only(top: 20),
                                child: AppInput(
                                  onTap: () {
                                    Utils.selectTime(
                                      context,
                                      createServiceController
                                          .closeTimeController.value,
                                      initialEntryMode:
                                          TimePickerEntryMode.input,
                                      previousTimeValidation: false,
                                    );
                                  },
                                  readOnly: true,
                                  validator: validateCloseTimeField,
                                  controller: createServiceController
                                      .closeTimeController.value,
                                  placeHolder: 'Close time',
                                  postfixIcon: GestureDetector(
                                    onTap: () {
                                      Utils.selectTime(
                                        context,
                                        createServiceController
                                            .closeTimeController.value,
                                        initialEntryMode:
                                            TimePickerEntryMode.input,
                                        previousTimeValidation: false,
                                      );
                                    },
                                    child: const Icon(
                                      FontAwesomeIcons.clock,
                                      color: AppColors.whiteColor,
                                    ),
                                  ),
                                  inputWidth: 175,
                                  horizontalMargin: 0,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      AppInput(
                        placeHolder: 'Pricing',
                        label: 'Budget',
                        controller:
                            createServiceController.budgetController.value,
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
                              return !prefenceController
                                      .loadingVibesAndPre.value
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
                                                right: 10,
                                              ),
                                              child: AppButton(
                                                text: prefenceController
                                                    .vibedata[index]
                                                        ['vibesName']
                                                    .toString()
                                                    .capitalize!,
                                                minWidth: 0,
                                                backgroundColor: prefenceController
                                                        .selectVibeData
                                                        .contains(
                                                            prefenceController
                                                                    .vibedata[
                                                                index]['_id'])
                                                    ? Colors.amber
                                                    : Colors.transparent,
                                                borderColor:
                                                    const Color.fromARGB(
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
                                          prefenceController
                                              .groupSizeData[index]['title'];
                                    },
                                    child: Obx(() {
                                      return Container(
                                        margin:
                                            const EdgeInsets.only(right: 10),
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
                                      prefenceController
                                              .selectChooseTime.value =
                                          prefenceController.chooseTime[index]
                                              ['title'];
                                    },
                                    child: Obx(() {
                                      return Container(
                                        margin:
                                            const EdgeInsets.only(right: 10),
                                        child: AppButton(
                                          text: prefenceController
                                              .chooseTime[index]['title'],
                                          minWidth: 90,
                                          backgroundColor: prefenceController
                                                      .selectChooseTime.value ==
                                                  prefenceController
                                                          .chooseTime[index]
                                                      ['title']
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
                                          prefenceController
                                              .chooseLocation[index]['title'];
                                    },
                                    child: Obx(() {
                                      return Container(
                                        margin:
                                            const EdgeInsets.only(right: 10),
                                        child: AppButton(
                                          text: prefenceController
                                              .chooseLocation[index]['title'],
                                          minWidth: 90,
                                          backgroundColor: prefenceController
                                                      .selectLocation.value ==
                                                  prefenceController
                                                          .chooseLocation[index]
                                                      ['title']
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
                              return !prefenceController
                                      .loadingVibesAndPre.value
                                  ? Wrap(
                                      children: List.generate(
                                        prefenceController
                                            .preferencesData.length,
                                        (index) {
                                          return GestureDetector(
                                            onTap: () {
                                              prefenceController
                                                  .selectPreferenceToggle(
                                                      index);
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
                                                borderColor:
                                                    const Color.fromARGB(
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
                          createServiceController.getMultipleImages();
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
                          height:
                              createServiceController.fileList.isEmpty ? 0 : 90,
                          width: createServiceController.fileList.isEmpty
                              ? 0
                              : 1.sw,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            shrinkWrap: true,
                            itemCount: createServiceController.fileList.length,
                            itemBuilder: (context, index) {
                              return CustomImagesBox(
                                path: createServiceController
                                    .fileList[index].path,
                                onRemove: () {
                                  createServiceController.fileList
                                      .removeAt(index);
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
                            if (_createServiceFormKey.currentState!
                                .validate()) {
                              if (prefenceController
                                  .createServiceValidation()) {
                                createServiceController
                                    .createService(prefenceController);
                              }
                            }
                          },
                          child: AppButton(
                            text: 'Create',
                            backgroundColor: Colors.amber,
                            textColor: AppColors.blackColor,
                            buttonLoader: createServiceController.loading.value,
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
      ),
    );
  }
}

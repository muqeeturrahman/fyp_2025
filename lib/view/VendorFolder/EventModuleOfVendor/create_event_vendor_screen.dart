import 'package:Fate/res/assets/assets_icons.dart';
import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/app_input.dart';
import 'package:Fate/res/components/bdwidget2.dart';
import 'package:Fate/res/components/custom_box_images.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/utils/utils.dart';
import 'package:Fate/viewModels/controller/location/location_controller.dart';
import 'package:Fate/viewModels/controller/vendor_controller/event/create_event/create_event_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:Fate/viewModels/form_validator/event_validator.dart';
import 'package:get/get.dart';

class CreateEventScreenVendor extends StatefulWidget {
  const CreateEventScreenVendor({super.key});

  @override
  State<CreateEventScreenVendor> createState() =>
      _CreateEventScreenVendorState();
}

class _CreateEventScreenVendorState extends State<CreateEventScreenVendor> {
  final createEventController = Get.put(CreateEventController());
  final locationController = Get.put(LocationController());
  final _formKey = GlobalKey<FormState>();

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
                  Get.back();
                },
                child: Image.asset(AssetsImages.backbutton)),
            title: Text(
              'Create Event',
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
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppInput(
                        placeHolder: "Enter Event Title",
                        label: 'Event title',
                        controller: createEventController.titleController.value,
                        validator: validateTitleField,
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(left: 8),
                                    child: Text(
                                      'Date',
                                      style: urbanistFont(
                                        color: Colors.white,
                                        fontsize: 14,
                                        fontweight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  TextFormField(
                                    controller: createEventController
                                        .dateController.value,
                                    autovalidateMode:
                                        AutovalidateMode.onUserInteraction,
                                    validator: validateDateField,
                                    readOnly: true,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14.sp,
                                    ),
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor: AppColors.inputBgColor,
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: const BorderSide(
                                            color: AppColors.bordercolor),
                                        borderRadius: BorderRadius.circular(
                                          25.r,
                                        ),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: const BorderSide(
                                            color: AppColors.bordercolor),
                                        borderRadius: BorderRadius.circular(
                                          25.r,
                                        ),
                                      ),
                                      errorBorder: OutlineInputBorder(
                                        borderSide: const BorderSide(
                                            color: AppColors.redColor),
                                        borderRadius: BorderRadius.circular(
                                          25.r,
                                        ),
                                      ),
                                      focusedErrorBorder: OutlineInputBorder(
                                        borderSide: const BorderSide(
                                            color: AppColors.redColor),
                                        borderRadius: BorderRadius.circular(
                                          25.r,
                                        ),
                                      ),
                                      hintText: '2024-08-08',
                                      hintStyle: urbanistFont(
                                          color: const Color(0xFFBDBDBD),
                                          fontweight: FontWeight.w400),
                                      suffixIcon: GestureDetector(
                                        onTap: () => Utils.selectDate(
                                          context,
                                          createEventController
                                              .dateController.value,
                                        ),
                                        child: const Icon(
                                          FontAwesomeIcons.calendar,
                                          color: Colors.white,
                                        ),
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
                      20.verticalSpace,
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(left: 8),
                                    child: Text(
                                      'Time',
                                      style: urbanistFont(
                                        color: Colors.white,
                                        fontsize: 14,
                                        fontweight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  TextFormField(
                                    onTap: () => Utils.selectTime(
                                      context,
                                      createEventController
                                          .timeController.value,
                                      previousTimeValidation: true,
                                      initialEntryMode:
                                          TimePickerEntryMode.input,
                                    ),
                                    controller: createEventController
                                        .timeController.value,
                                    autovalidateMode:
                                        AutovalidateMode.onUserInteraction,
                                    validator: validateTimeField,
                                    readOnly: true,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14.sp,
                                    ),
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor: AppColors.inputBgColor,
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: const BorderSide(
                                            color: AppColors.bordercolor),
                                        borderRadius: BorderRadius.circular(
                                          25.r,
                                        ),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: const BorderSide(
                                            color: AppColors.bordercolor),
                                        borderRadius: BorderRadius.circular(
                                          25.r,
                                        ),
                                      ),
                                      errorBorder: OutlineInputBorder(
                                        borderSide: const BorderSide(
                                            color: AppColors.redColor),
                                        borderRadius: BorderRadius.circular(
                                          25.r,
                                        ),
                                      ),
                                      focusedErrorBorder: OutlineInputBorder(
                                        borderSide: const BorderSide(
                                            color: AppColors.redColor),
                                        borderRadius: BorderRadius.circular(
                                          25.r,
                                        ),
                                      ),
                                      hintText: '5:00 PM',
                                      hintStyle: urbanistFont(
                                          color: const Color(0xFFBDBDBD),
                                          fontweight: FontWeight.w400),
                                      suffixIcon: GestureDetector(
                                        onTap: () => Utils.selectTime(
                                          context,
                                          createEventController
                                              .timeController.value,
                                          previousTimeValidation: true,
                                          initialEntryMode:
                                              TimePickerEntryMode.input,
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
                          ],
                        ),
                      ),
                      20.verticalSpace,
                      AppInput(
                        placeHolder: "Tap on icon to set location",
                        label: 'Location',
                        postfixIcon: GestureDetector(
                          onTap: () async {
                            createEventController.latitude.value =
                                locationController.latitude.value;
                            createEventController.longitude.value =
                                locationController.longitude.value;
                            createEventController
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
                        showPasswordIcon: false,
                        controller:
                            createEventController.locationController.value,
                        validator: validateLocationField,
                      ),
                      AppInput(
                        placeHolder: "Ticket URL",
                        label: 'Event ticket',
                        showPasswordIcon: false,
                        controller:
                            createEventController.ticketUrlController.value,
                        validator: validateUrlField,
                      ),
                      AppInput(
                        placeHolder: "Add description",
                        label: 'Description',
                        maxLines: 5,
                        controller:
                            createEventController.descriptionController.value,
                        validator: validateDescriptionField,
                      ),
                      20.verticalSpace,
                      GestureDetector(
                        onTap: () {
                          createEventController.getMultipleImages();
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
                              createEventController.fileList.isEmpty ? 0 : 90,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            shrinkWrap: true,
                            itemCount: createEventController.fileList.length,
                            itemBuilder: (context, index) {
                              return CustomImagesBox(
                                path:
                                    createEventController.fileList[index].path,
                                onRemove: () {
                                  createEventController.removeImage(index);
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
                            if (_formKey.currentState!.validate()) {
                              createEventController.createEvent(context);
                            }
                          },
                          child: AppButton(
                            text: 'Create',
                            backgroundColor: Colors.amber,
                            textColor: AppColors.blackColor,
                            buttonLoader: createEventController.loading.value,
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

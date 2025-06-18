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
import 'package:Fate/viewModels/controller/vendor_controller/event/update_event/update_event_controller.dart';
import 'package:Fate/viewModels/form_validator/event_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class EditEventScreen extends StatefulWidget {
  final dynamic eventData;
  const EditEventScreen({super.key, required this.eventData});

  @override
  State<EditEventScreen> createState() => _EditEventScreenState();
}

class _EditEventScreenState extends State<EditEventScreen> {
  final updateEventController = Get.put(UpdateEventController());
  final locationController = Get.put(LocationController());
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    updateEventController.setData(widget.eventData);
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
              'Edit Event',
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
                    children: [
                      AppInput(
                        placeHolder: "Enter Event Title",
                        label: 'Event title',
                        controller: updateEventController.titleController.value,
                        validator: validateTitleField,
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
                                    controller: updateEventController
                                        .dateController.value,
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
                                      hintText: '',
                                      hintStyle: urbanistFont(
                                          color: const Color(0xFFBDBDBD),
                                          fontweight: FontWeight.w400),
                                      suffixIcon: GestureDetector(
                                        onTap: () => Utils.selectDate(
                                          context,
                                          updateEventController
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
                                      updateEventController
                                          .dateController.value,
                                      previousTimeValidation: true,
                                      initialEntryMode:
                                          TimePickerEntryMode.input,
                                    ),
                                    controller: updateEventController
                                        .timeController.value,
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
                                      hintText: '',
                                      hintStyle: urbanistFont(
                                          color: const Color(0xFFBDBDBD),
                                          fontweight: FontWeight.w400),
                                      suffixIcon: GestureDetector(
                                        onTap: () => Utils.selectTime(
                                          context,
                                          updateEventController
                                              .dateController.value,
                                          previousTimeValidation: true,
                                          initialEntryMode:
                                              TimePickerEntryMode.input,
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
                      5.verticalSpace,
                      AppInput(
                        placeHolder: "Adress line",
                        label: 'Location',
                        postfixIcon: GestureDetector(
                          onTap: () async {
                            updateEventController.latitude.value =
                                locationController.latitude.value;
                            updateEventController.longitude.value =
                                locationController.longitude.value;
                            updateEventController.addressController.value.text =
                                await locationController.getAddressFromLatLng(
                              locationController.latitude.value,
                              locationController.longitude.value,
                            );
                          },
                          child: Transform.scale(
                              scale: 0.5,
                              child: SvgPicture.asset(
                                AssetsIcons.locationSvg,
                              )),
                        ),
                        showPasswordIcon: false,
                        controller:
                            updateEventController.addressController.value,
                        validator: validateLocationField,
                      ),
                      AppInput(
                        placeHolder: "Ticket URL",
                        label: 'Event ticket',
                        showPasswordIcon: false,
                        controller:
                            updateEventController.ticketUrlController.value,
                        validator: validateUrlField,
                      ),
                      AppInput(
                        placeHolder: "Add description",
                        label: 'Description',
                        maxLines: 5,
                        controller:
                            updateEventController.descriptionController.value,
                        validator: validateDescriptionField,
                      ),
                      GestureDetector(
                        onTap: () {
                          updateEventController.getMultipleImages();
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
                              updateEventController.fileList.isEmpty ? 0 : 90,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            shrinkWrap: true,
                            itemCount: updateEventController.fileList.length,
                            itemBuilder: (context, index) {
                              return CustomImagesBox(
                                imageType: updateEventController.fileList[index]
                                    ["type"],
                                path: updateEventController.fileList[index]
                                    ["path"],
                                onRemove: () {
                                  updateEventController.removeImage(index);
                                },
                              );
                            },
                          ),
                        );
                      }),
                      30.verticalSpace,
                      Obx(() {
                        return AppButton(
                          onPress: () {
                            if (_formKey.currentState!.validate()) {
                              updateEventController.updateEvent(context);
                            }
                          },
                          text: 'Update',
                          backgroundColor: Colors.amber,
                          textColor: AppColors.blackColor,
                          buttonLoader: updateEventController.loading.value,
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

import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/app_input.dart';
import 'package:Fate/res/components/bdwidget2.dart';
import 'package:Fate/viewModels/controller/vendor_controller/event/event_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../viewModels/form_validator/report_validator.dart';

class ReportEventScreen extends StatelessWidget {
  final VoidCallback? onpress;
  final EventController eventController;
  final String eventId;
  const ReportEventScreen(
      {super.key,
      this.onpress,
      required this.eventController,
      required this.eventId});

  @override
  Widget build(BuildContext context) {
    final reportFormKey = GlobalKey<FormState>();

    return BgWidget2(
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
                child: Image.asset(AssetsImages.backbutton)),
            title: Text(
              'Report Event',
              style: urbanistFont(fontsize: 24, fontweight: FontWeight.w600),
            ),
          ),
          body: SingleChildScrollView(
            child: Form(
              key: reportFormKey,
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          20.verticalSpace,
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Text(
                              'Reason',
                              style: urbanistFont(
                                color: const Color(0xffFFFFFF),
                                fontsize: 14,
                                fontweight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const SizedBox(height: 5),
                          DropdownButtonFormField<String>(
                            validator: validateReasonField,
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            icon: const Icon(
                              Icons.keyboard_arrow_down_outlined,
                              color: Colors.white,
                            ),
                            hint: Text("Activity",
                                style: urbanistFont(
                                    color: const Color(0xFFBDBDBD),
                                    fontweight: FontWeight.w400)),
                            dropdownColor: const Color(0xFF161616),
                            decoration: InputDecoration(
                              enabled: true,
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
                              focusedErrorBorder: OutlineInputBorder(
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
                            items: eventController.reson.map((String value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: Text(
                                  value,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14.sp,
                                  ),
                                ),
                              );
                            }).toList(),
                            onChanged: (newValue) {
                              eventController.resonController.value.text =
                                  newValue!;
                            },
                          ),
                        ],
                      ),
                    ),
                    20.verticalSpace,
                    AppInput(
                      placeHolder: 'Write your description',
                      label: 'Description',
                      verticalPadding: 10,
                      maxLines: 5,
                      controller: eventController.descriptionController.value,
                      validator: validateDescriptionField,
                    ),
                    20.verticalSpace,
                    Obx(() {
                      return AppButton(
                        onPress: () {
                          if (reportFormKey.currentState!.validate()) {
                            eventController.reportEvent(eventId);
                          }
                        },
                        text: 'Submit',
                        buttonLoader: eventController.reportLoading.value,
                        backgroundColor: Colors.amber,
                        textColor: Colors.black,
                      );
                    })
                  ]),
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/app_input.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ReasonCancelBooking extends StatelessWidget {
  final dynamic bookingController;
  final dynamic cancelBookingData;
  final bool isFromUser;

  const ReasonCancelBooking({
    super.key,
    required this.bookingController,
    this.cancelBookingData,
    this.isFromUser = true,
  });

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
                child: Image.asset(AssetsImages.backbutton)),
            title: Text(
              'Cancel Booking',
              style: urbanistFont(fontsize: 24, fontweight: FontWeight.w600),
            ),
          ),
          body: Column(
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
                      DropdownButtonFormField<dynamic>(
                        validator: (value) {
                          if (value == "" || value == null) {
                            return "* Required";
                          } else {
                            return null;
                          }
                        },
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        icon: const Icon(
                          Icons.keyboard_arrow_down_outlined,
                          color: Colors.white,
                        ),
                        hint: Text(
                          "Activity",
                          style: urbanistFont(
                            color: const Color(0xFFBDBDBD),
                            fontweight: FontWeight.w400,
                          ),
                        ),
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
                            borderRadius: BorderRadius.circular(25.r),
                          ),
                          disabledBorder: OutlineInputBorder(
                            borderSide:
                                const BorderSide(color: Color(0xFF947700)),
                            borderRadius: BorderRadius.circular(25.r),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderSide: const BorderSide(color: Colors.red),
                            borderRadius: BorderRadius.circular(25.r),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderSide: const BorderSide(color: Colors.red),
                            borderRadius: BorderRadius.circular(25.r),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide:
                                const BorderSide(color: Color(0xFF947700)),
                            borderRadius: BorderRadius.circular(25.r),
                          ),
                        ),
                        items: bookingController.reasons
                            .map<DropdownMenuItem<dynamic>>((dynamic value) {
                          return DropdownMenuItem<dynamic>(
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
                          bookingController.activityController.value.text =
                              newValue!;
                        },
                      ),
                    ],
                  ),
                ),
                20.verticalSpace,
                AppInput(
                  controller: bookingController.descriptionController,
                  placeHolder: 'Write your description',
                  label: 'Description',
                  verticalPadding: 10,
                  maxLines: 5,
                ),
                20.verticalSpace,
                Obx(() {
                  return AppButton(
                    buttonLoader: bookingController.cancelLoader.value,
                    onPress: () {
                      bookingController.cancelBookingServices(context,
                          bookingID: isFromUser
                              ? cancelBookingData['booking_id']
                              : cancelBookingData['_id']);
                    },
                    text: 'Continue',
                    backgroundColor: Colors.amber,
                    textColor: Colors.black,
                  );
                })
              ]),
        ),
      ),
    );
  }
}

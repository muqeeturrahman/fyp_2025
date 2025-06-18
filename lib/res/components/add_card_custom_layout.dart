import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/cancel_booking_dialog.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomPaymentCard extends StatefulWidget {
  const CustomPaymentCard({
    super.key,
  });

  @override
  State<CustomPaymentCard> createState() => _CustomPaymentCardState();
}

class _CustomPaymentCardState extends State<CustomPaymentCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(10),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            margin: const EdgeInsets.symmetric(horizontal: 30),
            width: 325.w,
            decoration: BoxDecoration(
              color: AppColors.backgroundColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Card holder name',
                      style: urbanistFont(
                          fontsize: 10, fontweight: FontWeight.w500),
                    ),
                    GestureDetector(
                      onTap: () {
                        showDialog(
                            barrierColor: Colors.black,
                            context: context,
                            builder: (BuildContext context) {
                              return CancelBookingDialog(
                                ontap1: () {
                                  Get.back();
                                },
                                ontap2: () {},
                                text1: 'Delete Card',
                                text2:
                                    'Are you sure you want to \n       delete this card?',
                              );
                            });
                      },
                      child: Image.asset(
                        'assets/cancelimage.png',
                      ),
                    ),
                  ],
                ),
                Text(
                  'Kevin Martin',
                  style: urbanistFont(
                    fontsize: 16,
                    fontweight: FontWeight.w600,
                    color: Colors.amber,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Card details',
                  style: urbanistFont(
                    fontsize: 12,
                    fontweight: FontWeight.w500,
                  ),
                ),
                8.verticalSpace,
                Text(
                  'Card No. *** *** **** 1234',
                  style: urbanistFont(
                    fontsize: 10,
                    fontweight: FontWeight.w400,
                  ),
                ),
                8.verticalSpace,
                Text(
                  'Expiry: 12-2027',
                  style: urbanistFont(
                    fontsize: 10,
                    fontweight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Credit card',
                      style: urbanistFont(
                        fontsize: 10,
                        fontweight: FontWeight.w400,
                      ),
                    ),
                    Image.asset(
                      'assets/visaimage.png', // Ensure you have the Visa logo image in your assets
                      height: 30.h,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

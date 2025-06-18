import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/bdwidget2.dart';
import 'package:Fate/res/components/your_booking_cancelled_dialog.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/view/UserFolder/sessionModule/addcard_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class PaymentScreen extends StatefulWidget {
  final String page;
  const PaymentScreen({super.key, required this.page});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  int _selectedMethod = 0;

  @override
  Widget build(BuildContext context) {
    return BgWidget2(
      children: SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.transparentcolor,
          appBar: AppBar(
            backgroundColor: AppColors.transparentcolor,
            centerTitle: true,
            leading: GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Image.asset(AssetsImages.backbutton),
            ),
            title: Text(
              'Payments',
              style: urbanistFont(fontsize: 24, fontweight: FontWeight.w600),
            ),
          ),
          body: Column(
            children: [
              Container(
                margin:
                    const EdgeInsets.symmetric(horizontal: 25, vertical: 25),
                height: 92.h,
                width: 345.w,
                decoration: BoxDecoration(
                  color: AppColors.backgroundColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.bordercolor),
                ),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Premium Chat Feature\nPurchase',
                        textAlign: TextAlign.start,
                        style: urbanistFont(
                            fontsize: 14, fontweight: FontWeight.w600),
                      ),
                      Text(
                        '\$20',
                        style: urbanistFont(
                            fontsize: 22, fontweight: FontWeight.w600),
                      )
                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                height: 300.h,
                width: 345.w,
                decoration: BoxDecoration(
                  color: AppColors.backgroundColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.bordercolor),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 15.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Payment method',
                            style: urbanistFont(
                                fontsize: 18,
                                fontweight: FontWeight.w600,
                                color: Colors.yellow),
                          ),
                          TextButton(
                            onPressed: () {
                              Get.to(() => const AddScreenCard());
                            },
                            child: Text(
                              'Add Card',
                              style: urbanistFont(
                                  fontsize: 16,
                                  fontweight: FontWeight.w600,
                                  color: Colors.yellow),
                            ),
                          ),
                        ],
                      ),
                    ),
                    _buildPaymentMethodTile(0),
                    _buildPaymentMethodTile(1),
                    _buildPaymentMethodTile(2),
                  ],
                ),
              ),
            ],
          ),
          bottomNavigationBar: Container(
            height: 227.h,
            decoration: const BoxDecoration(
                color: AppColors.backgroundColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
                border: Border(
                    top: BorderSide(color: AppColors.bordercolor, width: 1))),
            child: Column(
              children: [
                Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 29, vertical: 21),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Premium Chat Feature',
                        style: urbanistFont(
                          fontsize: 14,
                          fontweight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        '\$20',
                        style: urbanistFont(
                          fontsize: 14,
                          fontweight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 29,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Tax',
                        style: urbanistFont(
                          fontsize: 14,
                          fontweight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        '\$5',
                        style: urbanistFont(
                          fontsize: 14,
                          fontweight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                10.verticalSpace,
                Image.asset('assets/lineimage.png'),
                10.verticalSpace,
                Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 29,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total',
                        style: urbanistFont(
                          fontsize: 14,
                          fontweight: FontWeight.w400,
                          color: Colors.amber,
                        ),
                      ),
                      Text(
                        '\$5',
                        style: urbanistFont(
                          fontsize: 14,
                          fontweight: FontWeight.w600,
                          color: Colors.amber,
                        ),
                      ),
                    ],
                  ),
                ),
                10.verticalSpace,
                AppButton(
                  onPress: () {
                    widget.page == 'sessionscreen'
                        ? showDialog(
                            barrierColor: Colors.black,
                            context: context,
                            builder: (BuildContext context) {
                              return YourBookingCancelled(
                                text1: 'Purchase Successful',
                                text2:
                                    'You have Successfully purchased\nSubscription',
                                textbutton: 'Continue',
                                onpress: () {
                                  // Get.to(() => const ChatScreen());
                                },
                              );
                            })
                        : showDialog(
                            barrierColor: Colors.black,
                            context: context,
                            builder: (BuildContext context) {
                              return YourBookingCancelled(
                                text1: 'Purchase Successful',
                                text2:
                                    'You have Successfully purchased\nSubscription',
                                textbutton: 'Continue',
                                onpress: () {
                                  Get.close(2);
                                },
                              );
                            });
                  },
                  text: 'Continue',
                  backgroundColor: Colors.amber,
                  textColor: Colors.black,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentMethodTile(int index) {
    return RadioListTile(
      value: index,
      groupValue: _selectedMethod,
      onChanged: (value) {
        setState(() {
          _selectedMethod = value!;
        });
      },
      activeColor: AppColors.whiteColor,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.asset(
                'assets/visaimage.png',
                width: 50,
                height: 50,
              ),
              10.horizontalSpace,
              Text(
                'Ending with 1234',
                style: urbanistFont(fontsize: 12, fontweight: FontWeight.w500),
              ),
            ],
          ),
        ],
      ),
      controlAffinity: ListTileControlAffinity.trailing,
    );
  }
}

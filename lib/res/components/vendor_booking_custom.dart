import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VendorBookingDetailImage extends StatelessWidget {
  final bool isverified;

  const VendorBookingDetailImage({
    super.key,
    this.isverified = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 5),
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFF161616),
        borderRadius: BorderRadius.circular(21),
        border: Border.all(color: const Color(0xFF382D00), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                height: 125.h,
                margin: const EdgeInsets.all(10),
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(
                    Radius.circular(12),
                  ),
                  image: DecorationImage(
                    image: AssetImage('assets/cardpic.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
          14.verticalSpace,
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Text(
              'Gaming Activity - Call Of Duty Competition',
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
              ),
            ),
          ),
          14.verticalSpace,
        ],
      ),
    );
  }
}

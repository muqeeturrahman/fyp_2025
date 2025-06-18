import 'package:Fate/res/components/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RowButton extends StatelessWidget {
  const RowButton({
    super.key,
    required this.ontap1,
    required this.ontap2,
    this.textone = 'Skip',
    this.texttwo = 'Next',
  });

  final VoidCallback ontap1;
  final VoidCallback ontap2;
  final String textone;
  final String texttwo;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      child: FittedBox(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppButton(
              onPress: ontap1,
              text: textone,
              backgroundColor: Colors.amber,
              textColor: Colors.black,
              minWidth: 150,
              horizontalMargin: 0,
              verticalMargin: 13,
            ),
            10.horizontalSpace,
            AppButton(
              onPress: ontap2,
              text: texttwo,
              backgroundColor: Colors.transparent,
              textColor: Colors.white,
              minWidth: 150,
              horizontalMargin: 0,
              verticalMargin: 13,
              borderColor: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}

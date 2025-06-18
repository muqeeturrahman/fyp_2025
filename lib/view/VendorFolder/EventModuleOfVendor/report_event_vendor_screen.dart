import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/res/components/bdwidget2.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/app_input.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReportEventScreenVendor extends StatelessWidget {
  final VoidCallback? onpress;
  const ReportEventScreenVendor({super.key, this.onpress});

  @override
  Widget build(BuildContext context) {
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
          body: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppInput(
                  placeHolder: 'Activity',
                  postfixIcon: Image.asset('assets/dropdown.png'),
                  label: 'Reason',
                  verticalPadding: 10,
                ),
                const AppInput(
                  placeHolder: 'Write your description',
                  label: 'Description',
                  verticalPadding: 10,
                  maxLines: 5,
                ),
                20.verticalSpace,
                AppButton(
                  onPress: () {
                    Navigator.pop(context);
                    Navigator.pop(context);
                  },
                  text: 'Submit',
                  backgroundColor: Colors.amber,
                  textColor: Colors.black,
                )
              ]),
        ),
      ),
    );
  }
}

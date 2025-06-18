import 'package:Fate/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CancelledBokingScreen extends StatefulWidget {
  final dynamic cancelledbookingdata;
  const CancelledBokingScreen({super.key, this.cancelledbookingdata});

  @override
  State<CancelledBokingScreen> createState() => _CancelledBokingScreenState();
}

class _CancelledBokingScreenState extends State<CancelledBokingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.transparent,
        leading: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Image.asset('assets/backbutton.png')),
        title: Text(
          'Cancelled Bookings',
          style: urbanistFont(fontsize: 24, fontweight: FontWeight.w600),
        ),
      ),
      body: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Reason',
              style: urbanistFont(fontsize: 14, fontweight: FontWeight.w600),
            ),
            5.verticalSpace,
            widget.cancelledbookingdata['cancellation_reason'] == null
                ? Text(
                    'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the ',
                    style: urbanistFont(fontsize: 12, fontweight: FontWeight.w400),
                  )
                : Text(
                    widget.cancelledbookingdata['cancellation_reason'],
                    style: urbanistFont(fontsize: 12, fontweight: FontWeight.w400),
                  ),
            25.verticalSpace,
            Text(
              'Description',
              style: urbanistFont(fontsize: 14, fontweight: FontWeight.w600),
            ),
            5.verticalSpace,
            widget.cancelledbookingdata['cancellation_decription'] == null
                ? Text(
                    'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industrys standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing',
                    style: urbanistFont(fontsize: 12, fontweight: FontWeight.w400),
                  )
                : Text(
                    widget.cancelledbookingdata['cancellation_decription'],
                    style: urbanistFont(fontsize: 12, fontweight: FontWeight.w400),
                  ),
          ],
        ),
      ),
    );
  }
}

import 'dart:async';

import 'package:Fate/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

// ignore: must_be_immutable
class FourSquareCustomLocation extends StatefulWidget {
  final dynamic data;
  const FourSquareCustomLocation({super.key, this.data});

  @override
  State<FourSquareCustomLocation> createState() =>
      _FourSquareCustomLocationState();
}

class _FourSquareCustomLocationState extends State<FourSquareCustomLocation> {
  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();

  late CameraPosition _initialPosition;
  RxString address = "".obs;
  final List<Marker> _markers = [];

  @override
  void initState() {
    _initialPosition = CameraPosition(
      target: LatLng(
        widget.data["lat"],
        widget.data["lng"],
      ),
      zoom: 15,
    );
    _markers.add(
      Marker(
        markerId: const MarkerId("1"),
        position: LatLng(
          widget.data["lat"],
          widget.data["lng"],
        ),
      ),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Row(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Address',
                    style:
                        urbanistFont(fontsize: 16, fontweight: FontWeight.w600),
                  ),
                  Text(
                    widget.data["formattedAddress"].join('\n'),
                    style:
                        urbanistFont(fontsize: 12, fontweight: FontWeight.w500),
                  ),
                  10.verticalSpace,
                ],
              ),
            ],
          ),
          Container(
            width: 363.w,
            height: 200.h,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(color: Colors.amber)),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20.r),
              child: GoogleMap(
                mapType: MapType.normal,
                initialCameraPosition: _initialPosition,
                onMapCreated: (GoogleMapController controller) {
                  _controller.complete(controller);
                },
                markers: Set<Marker>.of(_markers),
              ),
            ),
          ),
          30.verticalSpace,
        ],
      ),
    );
  }
}

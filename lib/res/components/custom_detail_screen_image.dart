import 'package:Fate/res/colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomImage extends StatefulWidget {
  const CustomImage({super.key});

  @override
  State<CustomImage> createState() => _CustomImageState();
}

class _CustomImageState extends State<CustomImage> {
  int _current = 0;
  final CarouselSliderController _controller = CarouselSliderController();
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: AppColors.backgroundColor,
        borderRadius: BorderRadius.circular(21),
        border: Border.all(color: const Color(0xFF382D00), width: 1),
      ),
      child: Stack(
        children: [
          CarouselSlider(
            carouselController: _controller,
            options: CarouselOptions(
              height: 195,
              autoPlay: false,
              enlargeCenterPage: true,
              viewportFraction: 2.0,
              onPageChanged: (index, reason) {
                setState(() {
                  _current = index;
                });
              },
            ),
            items: [
              'assets/cardpic.png',
              'assets/cardpic.png',
              'assets/cardpic.png',
            ]
                .map(
                  (item) => Container(
                    margin: const EdgeInsets.all(10),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20.r),
                        child: Image.asset(
                          item,
                          fit: BoxFit.cover,
                          width: 0.9.sw,
                          height: 200.sh,
                        ),
                      ),
                    ),
                  ),
                )
                //  Container(
                //       decoration: BoxDecoration(
                //         borderRadius: BorderRadius.circular(10),
                //         // color: Colors.amber,
                //       ),
                //       child: Center(
                //         child: Image.asset(
                //           item,
                //           fit: BoxFit.cover,
                //           width: 0.9.sw,
                //           height: 200.sh,
                //         ),
                //       ),
                //     ))
                .toList(),
          ),
          Positioned(
            bottom: 15,
            left: 0.4.sw,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                'assets/cardpic.png',
                'assets/cardpic.png',
                'assets/cardpic.png',
              ].asMap().entries.map((entry) {
                return GestureDetector(
                  onTap: () => _controller.animateToPage(entry.key),
                  child: Container(
                    width: 12.0,
                    height: 12.0,
                    margin: const EdgeInsets.symmetric(
                        vertical: 8.0, horizontal: 4.0),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color:
                          (_current == entry.key ? Colors.amber : Colors.white),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/four_square_components/network_image_exception_widget.dart';
import 'package:Fate/res/components/four_square_components/network_image_progress_indicator.dart';
import 'package:Fate/viewModels/controller/FourSquare/foursquare_image_view_controller.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class FourSquareImageSliderView extends StatefulWidget {
  final List media;
  final double imageWidth;
  const FourSquareImageSliderView(
      {super.key, required this.media, this.imageWidth = 0.9});

  @override
  State<FourSquareImageSliderView> createState() =>
      _FourSquareImageSliderViewState();
}

class _FourSquareImageSliderViewState extends State<FourSquareImageSliderView> {
  final fourSquareImageViewController =
      Get.put(FourSquareImageViewController());
  final CarouselSliderController _controller = CarouselSliderController();

  @override
  void initState() {
    fourSquareImageViewController.addImages(widget.media);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: AppColors.backgroundColor,
        borderRadius: BorderRadius.circular(21),
        border: Border.all(color: const Color(0xFF382D00), width: 1),
      ),
      child: Obx(() {
        return Stack(
          alignment: Alignment.bottomCenter,
          children: [
            CarouselSlider(
              carouselController: _controller,
              options: CarouselOptions(
                height: 195,
                autoPlay: false,
                enlargeCenterPage: true,
                viewportFraction: 2.0,
                enableInfiniteScroll: false,
                onPageChanged: (index, reason) {
                  fourSquareImageViewController.changeCurrent(index);
                },
              ),
              items: widget.media.isNotEmpty
                  ? widget.media.asMap().entries.map((entry) {
                      int index = entry.key;
                      // var item = entry.value;
                      return Container(
                        margin: const EdgeInsets.all(10),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20.r),
                            child: Image.network(
                              fourSquareImageViewController.imagesList[index],
                              loadingBuilder:
                                  (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return NetworkImageProgressIndicator(
                                  loadingProgress: loadingProgress,
                                );
                              },
                              errorBuilder: (context, exception, stackTrace) {
                                return NetworkImageExceptionWidget(
                                  onPress: () {
                                    fourSquareImageViewController
                                        .reLoadImage(index);
                                  },
                                );
                              },
                              fit: BoxFit.cover,
                              width: widget.imageWidth.sw,
                              height: 200.sh,
                            ),
                          ),
                        ),
                      );
                    }).toList()
                  : [
                      Container(
                        margin: const EdgeInsets.all(10),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20.r),
                            child: Image.network(
                              fourSquareImageViewController.placehlderUrl.value,
                              fit: BoxFit.cover,
                              width: widget.imageWidth.sw,
                              height: 200.sh,
                            ),
                          ),
                        ),
                      ),
                    ],
            ),
            widget.media.length > 1
                ? Positioned(
                    bottom: 15,
                    child: SizedBox(
                      width: widget.imageWidth.sw,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: widget.media.asMap().entries.map((entry) {
                          return GestureDetector(
                            onTap: () {
                              _controller.animateToPage(entry.key);
                            },
                            child: Container(
                              width: 12.0,
                              height: 12.0,
                              margin: const EdgeInsets.symmetric(
                                  vertical: 8.0, horizontal: 4.0),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: (fourSquareImageViewController
                                            .current.value ==
                                        entry.key
                                    ? Colors.amber
                                    : Colors.white),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  )
                : Container(),
          ],
        );
      }),
    );
  }
}

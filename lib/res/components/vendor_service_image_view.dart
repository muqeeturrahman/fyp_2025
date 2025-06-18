import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/res/components/four_square_components/network_image_exception_widget.dart';
import 'package:Fate/res/components/four_square_components/network_image_progress_indicator.dart';
import 'package:Fate/res/components/image_viewer_dialog.dart';
import 'package:Fate/viewModels/controller/global_image_controller/global_image_controller.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class VendorImageSliderView extends StatefulWidget {
  final List media;
  final double imageWidth;
  const VendorImageSliderView(
      {super.key, required this.media, this.imageWidth = 0.9});

  @override
  State<VendorImageSliderView> createState() => _VendorImageSliderViewState();
}

class _VendorImageSliderViewState extends State<VendorImageSliderView> {
  final CarouselSliderController _controller = CarouselSliderController();
  @override
  void initState() {
    Future.delayed(Duration.zero, () {
      GlobalImageController.addImages(widget.media);
    });
    super.initState();
  }

  @override
  void dispose() {
    Future.delayed(Duration.zero, () {
      GlobalImageController.reset();
    });
    super.dispose();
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
        return GlobalImageController.imagesList.isEmpty
            ? ClipRect(
                child: Container(
                    margin: EdgeInsets.all(10),
                    width: widget.imageWidth.sw,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade900,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Center(child: Text("No Image"))),
              )
            : Stack(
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
                        GlobalImageController.current.value = index;
                      },
                    ),
                    items: GlobalImageController.imagesList
                        .asMap()
                        .entries
                        .map((entry) {
                      int index = entry.key;
                      // var item = entry.value;
                      return Container(
                        margin: const EdgeInsets.all(10),
                        child: GestureDetector(
                          onTap: () {
                            showDialog(
                              context: context,
                              barrierDismissible: true,
                              barrierColor: Colors.black87,
                              useSafeArea: true,
                              builder: (BuildContext context) {
                                return ImageViewerDialog(
                                  imageUrl:
                                      GlobalImageController.imagesList[index],
                                );
                              },
                            );
                          },
                          child: Container(
                            width: widget.imageWidth.sw,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade900,
                              borderRadius: BorderRadius.circular(20.r),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20.r),
                              child: Image.network(
                                GlobalImageController.imagesList[index],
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
                                      GlobalImageController.reLoadImage(index);
                                    },
                                  );
                                },
                                fit: BoxFit.cover,
                                width: widget.imageWidth.sw,
                                height: 200.sh,
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  GlobalImageController.imagesList.length > 1
                      ? Positioned(
                          bottom: 15,
                          child: SizedBox(
                            width: widget.imageWidth.sw,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: GlobalImageController.imagesList
                                  .asMap()
                                  .entries
                                  .map((entry) {
                                return GestureDetector(
                                  onTap: () {
                                    _controller.animateToPage(entry.key);
                                  },
                                  child: Container(
                                    width: 12.0,
                                    height: 12.0,
                                    margin: const EdgeInsets.symmetric(
                                      vertical: 8.0,
                                      horizontal: 4.0,
                                    ),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: (GlobalImageController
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

import 'package:Fate/res/colors/app_colors.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:custom_rating_bar/custom_rating_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Review {
  final String reviewerName;
  final double rating;
  final String reviewText;

  Review({
    required this.reviewerName,
    required this.rating,
    required this.reviewText,
  });
}

class ReviewsSection extends StatefulWidget {
  final int reviewCount;

  final dynamic reviews;
  final dynamic averagerating;

  const ReviewsSection({
    super.key,
    required this.reviewCount,
    required this.reviews,
    this.averagerating,
  });

  @override
  State<ReviewsSection> createState() => _ReviewsSectionState();
}

class _ReviewsSectionState extends State<ReviewsSection> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: SizedBox(
        height: MediaQuery.of(context).size.height,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(20.0),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 5.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Rating (${widget.reviews.length.toString()})',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                  Container(
                    height: 47,
                    width: 97,
                    decoration: BoxDecoration(
                      color: AppColors.backgroundColor,
                      border: Border.all(color: AppColors.bordercolor.withOpacity(0.4), width: 1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Rating ${widget.averagerating.toString()}',
                          style: urbanistFont(fontsize: 10, fontweight: FontWeight.w400),
                        ),
                        4.horizontalSpace,
                        const Icon(Icons.star, color: Colors.yellow, size: 20),
                      ],
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: widget.reviews.length,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return ReviewWidget(review: widget.reviews[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ReviewWidget extends StatefulWidget {
  final dynamic review;

  const ReviewWidget({super.key, required this.review});

  @override
  State<ReviewWidget> createState() => _ReviewWidgetState();
}

class _ReviewWidgetState extends State<ReviewWidget> {
  double currentRating = 2.0;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF161616),
      margin: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25.0),
      ),
      child: Padding(
        padding: EdgeInsets.only(left: 20.w, right: 20.w, top: 10.h, bottom: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${widget.review["user"]["profileId"]["firstName"]} ${widget.review["user"]["profileId"]["lastName"]}',
                  style: urbanistFont(fontsize: 14, fontweight: FontWeight.w600),
                ),
                Row(
                  children: [
                    Text(
                      'Rating ${widget.review["rating"].toString()}',
                      style: urbanistFont(fontsize: 12, fontweight: FontWeight.w400),
                    ),
                    const SizedBox(width: 5),
                    Opacity(
                      opacity: 0.9,
                      child: RatingBar.readOnly(
                        filledIcon: Icons.star,
                        emptyIcon: Icons.star_border,
                        size: 30,
                        alignment: Alignment.center,
                        initialRating: double.parse(widget.review["rating"].toString()),
                        maxRating: 5,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 5),
            Text(
              widget.review["review"],
              style: urbanistFont(fontsize: 12, fontweight: FontWeight.w400),
            ),
          ],
        ),
      ),
    );
  }
}

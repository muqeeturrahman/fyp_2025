import 'package:Fate/utils/fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

class FourSquareReview {
  final String reviewerName;
  final double rating;
  final String reviewText;

  FourSquareReview({
    required this.reviewerName,
    required this.rating,
    required this.reviewText,
  });
}

class FourSquareReviewsScreen extends StatefulWidget {
  final int reviewCount;

  final dynamic reviews;
  final dynamic averagerating;

  const FourSquareReviewsScreen({
    super.key,
    required this.reviewCount,
    required this.reviews,
    this.averagerating,
  });

  @override
  State<FourSquareReviewsScreen> createState() =>
      _FourSquareReviewsScreenState();
}

class _FourSquareReviewsScreenState extends State<FourSquareReviewsScreen> {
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
              width: 1.sw,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(10.0),
              ),
              margin: EdgeInsets.symmetric(horizontal: 10.w),
              padding: EdgeInsets.symmetric(vertical: 5.0, horizontal: 10.w),
              child: Text(
                '${widget.reviewCount.toString()} Reviews',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                ),
              ),
            ),
            5.verticalSpace,
            Expanded(
              child: ListView.builder(
                itemCount: widget.reviews[1]["items"].length,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return ReviewWidget(
                    review: widget.reviews[1]["items"][index],
                  );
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
  String convertMilliSecToFomatedDate(int timestamp) {
    // Step 1: Convert the timestamp to a DateTime object
    DateTime date = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
    // Step 2: Format the DateTime object into the desired format
    String formattedDate = DateFormat('MMMM d, yyyy').format(date);
    // Output the result
    debugPrint(formattedDate); // Output: June 14, 2013
    return formattedDate;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF161616),
      margin: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25.0),
      ),
      child: Padding(
        padding:
            EdgeInsets.only(left: 20.w, right: 20.w, top: 10.h, bottom: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ${widget.review["user"]["photo"]["prefix"]}300x300${widget.review["user"]["photo"]["suffix"]}
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                backgroundColor: Colors.black45,
                backgroundImage: NetworkImage(
                    '${widget.review["user"]["photo"]["prefix"]}300x300${widget.review["user"]["photo"]["suffix"]}'),
              ),
              title: Text(
                '${widget.review["user"]["firstName"]} ${widget.review["user"]["lastName"]}',
                style: urbanistFont(fontsize: 18, fontweight: FontWeight.w600),
              ),
              trailing: Text(
                convertMilliSecToFomatedDate(widget.review["createdAt"]),
                style: urbanistFont(fontsize: 12, fontweight: FontWeight.w400),
              ),
            ),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     Text(
            //       '${widget.review["user"]["firstName"]} ${widget.review["user"]["lastName"]}',
            //       style:
            //           urbanistFont(fontsize: 18, fontweight: FontWeight.w600),
            //     ),
            //     Text(
            //       convertMilliSecToFomatedDate(widget.review["createdAt"]),
            //       style:
            //           urbanistFont(fontsize: 12, fontweight: FontWeight.w400),
            //     ),
            //     // Row(
            //     //   children: [
            //     //     Text(
            //     //       'Rating ${widget.review["rating"].toString()}',
            //     //       style: urbanistFont(
            //     //           fontsize: 12, fontweight: FontWeight.w400),
            //     //     ),
            //     //     const SizedBox(width: 5),
            //     //     Opacity(
            //     //       opacity: 0.9,
            //     //       child: RatingBar.readOnly(
            //     //         filledIcon: Icons.star,
            //     //         emptyIcon: Icons.star_border,
            //     //         size: 30,
            //     //         alignment: Alignment.center,
            //     //         initialRating:
            //     //             double.parse(widget.review["rating"].toString()),
            //     //         maxRating: 5,
            //     //       ),
            //     //     ),
            //     //   ],
            //     // ),
            //   ],
            // ),

            const SizedBox(height: 5),
            Text(
              widget.review["text"],
              style: urbanistFont(fontsize: 12, fontweight: FontWeight.w400),
            ),
          ],
        ),
      ),
    );
  }
}

// class SubscriptionCard extends StatefulWidget {
//   final String title;
//   final String subtitle;
//   final String description;
//   final bool isToggled;
//   final ValueChanged<bool> onToggle;

//   const SubscriptionCard({
//     required this.title,
//     required this.subtitle,
//     required this.description,
//     required this.isToggled,
//     required this.onToggle,
//     Key? key,
//   }) : super(key: key);

//   @override
//   State<SubscriptionCard> createState() => _SubscriptionCardState();
// }

// class _SubscriptionCardState extends State<SubscriptionCard> {
//   late bool isToggled;

//   @override
//   void initState() {
//     super.initState();
//     isToggled = widget.isToggled;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 333.w,
//       height: 140.h,
//       padding: EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: AppColors.backgroundColor,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Colors.black),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 widget.title,
//                 style: urbanistFont(fontsize: 16, fontweight: FontWeight.w600, color: Colors.amber),
//               ),
//               Text(
//                 widget.subtitle,
//                 style: urbanistFont(fontsize: 14, fontweight: FontWeight.w500, color: Colors.white),
//               ),
//               8.verticalSpace,
//               Text(
//                 widget.description,
//                 style: urbanistFont(fontsize: 12, fontweight: FontWeight.w400, color: Colors.white),
//               ),
//             ],
//           ),
//           GestureDetector(
//             onTap: () {
//               setState(() {
//                 isToggled = !isToggled;
//               });
//               widget.onToggle(isToggled);
//             },
//             child: Container(
//               width: 24.w,
//               height: 24.h,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: isToggled ? Colors.white : Colors.yellow,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

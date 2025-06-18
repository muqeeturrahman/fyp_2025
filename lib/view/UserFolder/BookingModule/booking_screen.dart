import 'package:Fate/res/components/app_button.dart';
import 'package:Fate/res/components/build_user_booking_list.dart';
import 'package:Fate/viewModels/controller/users_controllers/booking/booking_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final bookcontroller = Get.put(BookingController());

  @override
  void initState() {
    bookcontroller.getbookingServices(tapStatus: 'ongoing');
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.only(top: 20),
            child: Obx(() {
              return Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: AppButton(
                          onPress: () {
                            bookcontroller.userStartindex.value = 0;
                            bookcontroller.getbookingServices(
                                tapStatus: 'ongoing');
                          },
                          text: 'On Going',
                          textColor: bookcontroller.userStartindex.value == 0
                              ? Colors.black
                              : Colors.white,
                          backgroundColor:
                              bookcontroller.userStartindex.value == 0
                                  ? Colors.amber
                                  : const Color(0xFF161616),
                          minWidth: 110,
                          horizontalMargin: 15,
                          verticalMargin: 15,
                        ),
                      ),
                      Expanded(
                        child: AppButton(
                          onPress: () {
                            bookcontroller.userStartindex.value = 1;
                            bookcontroller.getbookingServices(
                                tapStatus: 'cancelled');
                          },
                          text: 'Cancelled',
                          textColor: bookcontroller.userStartindex.value == 1
                              ? Colors.black
                              : Colors.white,
                          backgroundColor:
                              bookcontroller.userStartindex.value == 1
                                  ? Colors.amber
                                  : const Color(0xFF161616),
                          minWidth: 110,
                          horizontalMargin: 10,
                          verticalMargin: 15,
                        ),
                      ),
                      Expanded(
                        child: AppButton(
                          onPress: () {
                            bookcontroller.userStartindex.value = 2;
                            bookcontroller.getbookingServices(
                                tapStatus: 'completed');
                          },
                          text: 'Completed',
                          textColor: bookcontroller.userStartindex.value == 2
                              ? Colors.black
                              : Colors.white,
                          backgroundColor:
                              bookcontroller.userStartindex.value == 2
                                  ? Colors.amber
                                  : const Color(0xFF161616),
                          minWidth: 110,
                          horizontalMargin: 5,
                          verticalMargin: 15,
                        ),
                      ),
                    ],
                  ),
                  Obx(() {
                    switch (bookcontroller.userStartindex.value) {
                      case 0:
                        return buildUserBookingList(
                          bookcontroller.ongoingBooking,
                          bookcontroller.ongoingLoader.value,
                          0,
                          bookcontroller,
                        );
                      case 1:
                        return buildUserBookingList(
                          bookcontroller.cancelledBooking,
                          bookcontroller.cancelledBookingLoader.value,
                          1,
                          bookcontroller,
                        );
                      case 2:
                        return buildUserBookingList(
                          bookcontroller.completedBooking,
                          bookcontroller.completedBookingLoader.value,
                          2,
                          bookcontroller,
                        );
                      default:
                        return Container();
                    }
                  }),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}

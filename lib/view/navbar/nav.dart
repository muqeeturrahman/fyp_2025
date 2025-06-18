import 'package:Fate/res/assets/assets_icons.dart';
import 'package:Fate/res/components/bdwidget.dart';
import 'package:Fate/res/components/bdwidget2.dart';
import 'package:Fate/res/components/custom_drawer_user.dart';
import 'package:Fate/res/components/nav_appbar.dart';
import 'package:Fate/res/components/vendor_custom_drawer.dart';
import 'package:Fate/utils/app_keys.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/utils/global.dart';
import 'package:Fate/view/UserFolder/BookingModule/booking_screen.dart';
import 'package:Fate/view/UserFolder/Dashboard/edit_profile_user_screen.dart';
import 'package:Fate/view/UserFolder/Dashboard/homescreen.dart';
import 'package:Fate/view/UserFolder/Dashboard/notification_screen.dart';
import 'package:Fate/view/UserFolder/Dashboard/profile_screen.dart';
import 'package:Fate/view/UserFolder/eventsmodule/create_event_screen.dart';
import 'package:Fate/view/UserFolder/eventsmodule/events_screen.dart';
import 'package:Fate/view/UserFolder/sessionModule/session_screen.dart';
import 'package:Fate/view/VendorFolder/BookingModuleOfVendor/booking_screen_of_vendor_screen.dart';
import 'package:Fate/view/VendorFolder/DashboardModuleOfVendor/edit_profile_of_vendor.dart';
import 'package:Fate/view/VendorFolder/DashboardModuleOfVendor/home_screen_of_vendor.dart';
import 'package:Fate/view/VendorFolder/DashboardModuleOfVendor/profile_screen_0f_vendor.dart';
import 'package:Fate/view/VendorFolder/EventModuleOfVendor/create_event_vendor_screen.dart';
import 'package:Fate/view/VendorFolder/EventModuleOfVendor/event_screen_vendor.dart';
import 'package:Fate/view/VendorFolder/ServicesModuleOfVendor/create_services_vendor_screen.dart';
import 'package:Fate/view/VendorFolder/ServicesModuleOfVendor/services_view_screen_vendor.dart';
import 'package:Fate/view/authScreens/choose_your_group_screen.dart';
import 'package:Fate/viewModels/controller/Notification_controller/notification_controller.dart';
import 'package:Fate/viewModels/controller/nav/nav_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class Nav extends StatefulWidget {
  const Nav({super.key});

  @override
  State<Nav> createState() => _NavState();
}

class _NavState extends State<Nav> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  final navController = Get.put(NavController());
  final notificationcontroller = Get.put(NotificationController());

  @override
  Widget build(BuildContext context) {
    var userScreens = [
      const HomeScreen(),
      const ProfileScreen(),
      const BookingScreen(),
      const EventsScreen(),
      const SessionScreen(),
    ];
    var vendorsScreens = [
      const HomeScreenVendor(),
      const ProfileScreenOfVendor(),
      const BookingScreenVendor(),
      const EventsScreenVendor(),
      const ServicesViewScreen(),
    ];
    return Obx(() {
      return user == 'organization'
          ? BgWidget2(
              children: PopScope(
                canPop: false,
                onPopInvokedWithResult: (didPop, dynamic) {},
                child: Scaffold(
                  backgroundColor: Colors.transparent,
                  // drawerScrimColor: Colors.black.withOpacity(0.9),
                  appBar: PreferredSize(
                    preferredSize: Size(1.sw, 60),
                    child: Obx(() {
                      return navController.navigationBarIndexValue.value == 0
                          ? navAppbar(
                              onDrawerTap: () {
                                scaffoldKey.currentState!.openDrawer();
                              },
                              showNotificationIcon: true,
                              onNotificationTap: () {
                                Get.to(() => const NotificationScreen());
                              },
                            )
                          : navController.navigationBarIndexValue.value == 1
                              ? navAppbar(
                                  onDrawerTap: () {
                                    scaffoldKey.currentState!.openDrawer();
                                  },
                                  centerTitle: true,
                                  showOtherIcon: AssetsIcons.editSvg,
                                  onOtherIconTap: () {
                                    Get.to(
                                        () => const EditProfileVendorScreen());
                                  },
                                )
                              : navController.navigationBarIndexValue.value == 2
                                  ? navAppbar(
                                      onDrawerTap: () {
                                        scaffoldKey.currentState!.openDrawer();
                                      },
                                      centerTitle: true,
                                      showNotificationIcon: true,
                                      title: 'Booking',
                                      onNotificationTap: () {
                                        Get.to(
                                            () => const NotificationScreen());
                                      },
                                    )
                                  : navController
                                              .navigationBarIndexValue.value ==
                                          3
                                      ? navAppbar(
                                          onDrawerTap: () {
                                            scaffoldKey.currentState!
                                                .openDrawer();
                                          },
                                          centerTitle: true,
                                          title: 'Events',
                                          showOtherIcon: AssetsIcons.addSvg,
                                          onOtherIconTap: () {
                                            Get.to(() =>
                                                const CreateEventScreenVendor());
                                          },
                                          showNotificationIcon: false,
                                        )
                                      : navController.navigationBarIndexValue
                                                  .value ==
                                              4
                                          ? navAppbar(
                                              onDrawerTap: () {
                                                scaffoldKey.currentState!
                                                    .openDrawer();
                                              },
                                              centerTitle: true,
                                              showNotificationIcon: true,
                                              title: 'Services',
                                              showOtherIcon: AssetsIcons.addSvg,
                                              onOtherIconTap: () {
                                                Get.to(() =>
                                                    const CreateServiceVendorScreen());
                                              },
                                              onNotificationTap: () {
                                                Get.to(() =>
                                                    const NotificationScreen());
                                              },
                                            )
                                          : AppBar();
                    }),
                  ),

                  drawer: const VendorCustomDrawer(),

                  key: scaffoldKey,
                  body: vendorsScreens[
                      navController.navigationBarIndexValue.value],

                  extendBody: true,
                  floatingActionButtonLocation:
                      FloatingActionButtonLocation.centerDocked,
                  floatingActionButton: SizedBox(
                    width: 70.0,
                    height: 70.0,
                    child: FloatingActionButton(
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.amber,
                            border: Border.all(color: Colors.amber, width: 2),
                          ),
                          child: Image.asset('assets/homebutton.png'),
                        ),
                        onPressed: () {
                          navController.onItemTaapped(0);
                        }),
                  ),
                  bottomNavigationBar: Obx(() {
                    return BottomAppBar(
                      child: Container(
                        color: Colors.black,
                        height: 80.h,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 13, right: 13),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              Column(
                                children: [
                                  IconButton(
                                    icon: navController.navigationBarIndexValue
                                                .value ==
                                            1
                                        ? Image.asset(
                                            "assets/profileselectedicon.png",
                                            // scale: 4,
                                          )
                                        : Image.asset(
                                            "assets/profileicon.png",
                                            // scale: 4,
                                          ),
                                    onPressed: () {
                                      navController.onItemTaapped(1);
                                    },
                                  ),
                                  Text(
                                    'Profile',
                                    style: urbanistFont(
                                        fontsize: 10,
                                        color: navController
                                                    .navigationBarIndexValue
                                                    .value ==
                                                1
                                            ? Colors.amber
                                            : Colors.grey),
                                  )
                                ],
                              ),
                              Column(
                                children: [
                                  IconButton(
                                    icon: navController.navigationBarIndexValue
                                                .value ==
                                            2
                                        ? Image.asset(
                                            "assets/bookingselected.png",
                                          )
                                        : Image.asset(
                                            "assets/bookingicon.png",
                                          ),
                                    onPressed: () {
                                      navController.onItemTaapped(2);
                                    },
                                  ),
                                  Text(
                                    'Booking',
                                    style: urbanistFont(
                                        fontsize: 10,
                                        color: navController
                                                    .navigationBarIndexValue
                                                    .value ==
                                                2
                                            ? Colors.amber
                                            : Colors.grey),
                                  )
                                ],
                              ),
                              SizedBox(width: 20.w),
                              Column(
                                children: [
                                  IconButton(
                                    icon: navController.navigationBarIndexValue
                                                .value ==
                                            3
                                        ? Image.asset(
                                            "assets/eventselected.png",
                                            // scale: 4,
                                            // color: Colors.orange,
                                          )
                                        : Image.asset(
                                            "assets/eventsicon.png",
                                            // scale: 4,
                                            // color: Colors.orange,
                                          ),
                                    onPressed: () {
                                      navController.onItemTaapped(3);
                                    },
                                  ),
                                  Text(
                                    'Events',
                                    style: urbanistFont(
                                      fontsize: 10,
                                      color: navController
                                                  .navigationBarIndexValue
                                                  .value ==
                                              3
                                          ? Colors.amber
                                          : Colors.grey,
                                    ),
                                  )
                                ],
                              ),
                              Column(
                                children: [
                                  IconButton(
                                    icon: navController.navigationBarIndexValue
                                                .value ==
                                            4
                                        ? Image.asset(
                                            "assets/bookingselected.png",
                                            // scale: 4,
                                            // color: Colors.orange,
                                          )
                                        : Image.asset(
                                            "assets/sessionicon.png",
                                            // scale: 4,
                                            // color: Colors.orange,
                                          ),
                                    onPressed: () {
                                      navController.onItemTaapped(4);
                                    },
                                  ),
                                  Text(
                                    'Services',
                                    style: urbanistFont(
                                      fontsize: 10,
                                      color: navController
                                                  .navigationBarIndexValue
                                                  .value ==
                                              4
                                          ? Colors.amber
                                          : Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                  // ),
                ),
              ),
            )
          : BgWidget(
              children: PopScope(
                canPop: false,
                onPopInvokedWithResult: (didPop, dynamic) {},
                child: SafeArea(
                  child: Scaffold(
                    resizeToAvoidBottomInset: false,
                    extendBodyBehindAppBar: true,
                    backgroundColor: Colors.transparent,

                    appBar: navController.navigationBarIndexValue.value == 0
                        ? navAppbar(
                            onDrawerTap: () {
                              scaffoldKey.currentState!.openDrawer();
                            },
                            showNotificationIcon: true,
                            onNotificationTap: () {
                              // notificationcontroller.getNotification();

                              Get.to(() => const NotificationScreen());
                            },
                          )
                        : navController.navigationBarIndexValue.value == 1
                            ? navAppbar(
                                onDrawerTap: () {
                                  scaffoldKey.currentState!.openDrawer();
                                },
                                centerTitle: true,
                                showOtherIcon: AssetsIcons.editSvg,
                                onOtherIconTap: () {
                                  Get.to(() => const EditProfileUserScreen());
                                },
                              )
                            : navController.navigationBarIndexValue.value == 2
                                ? navAppbar(
                                    onDrawerTap: () {
                                      scaffoldKey.currentState!.openDrawer();
                                    },
                                    centerTitle: true,
                                    showNotificationIcon: true,
                                    title: 'Booking',
                                    onNotificationTap: () {
                                      Get.to(() => const NotificationScreen());
                                    },
                                  )
                                : navController.navigationBarIndexValue.value ==
                                        3
                                    ? navAppbar(
                                        onDrawerTap: () {
                                          scaffoldKey.currentState!
                                              .openDrawer();
                                        },
                                        centerTitle: true,
                                        showNotificationIcon: false,
                                        title: 'Events',
                                        showOtherIcon: AssetsIcons.addSvg,
                                        onOtherIconTap: () {
                                          Get.to(
                                              () => const CreateEventScreen());
                                        },
                                      )
                                    : navController.navigationBarIndexValue
                                                .value ==
                                            4
                                        ? navAppbar(
                                            onDrawerTap: () {
                                              scaffoldKey.currentState!
                                                  .openDrawer();
                                            },
                                            centerTitle: true,
                                            showNotificationIcon: true,
                                            title: '',
                                            showOtherIcon: AssetsIcons.addSvg,
                                            onOtherIconTap: () {
                                              Get.to(() =>
                                                  const ChooseYourGroupScreen(
                                                    from: AppKeys
                                                        .createSessionKey,
                                                  ));

                                              //Create Session
                                            },
                                            onNotificationTap: () {
                                              Get.to(() =>
                                                  const NotificationScreen());
                                            },
                                          )
                                        : AppBar(),
                    drawer: const CustomDrawerUser(),

                    key: scaffoldKey,
                    body:
                        // scaffoldKey.currentState!.isDrawerOpen
                        //     ? Stack(
                        //         children: [
                        //           screens[navController.navigationBarIndexValue.value],
                        //           Positioned(
                        //             child: GlassContainer(
                        //               width: 1.sw,
                        //               height: 1.sh,
                        //               blur: 50,
                        //             ),
                        //           ),
                        //         ],
                        //       )
                        userScreens[
                            navController.navigationBarIndexValue.value],

                    floatingActionButtonLocation:
                        FloatingActionButtonLocation.centerDocked,
                    floatingActionButton: SizedBox(
                      width: 70.0,
                      height: 70.0,
                      child: FloatingActionButton(
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.amber,
                              border: Border.all(color: Colors.amber, width: 2),
                            ),
                            child: Image.asset('assets/homebutton.png'),
                          ),
                          onPressed: () {
                            navController.onItemTaapped(0);
                          }),
                    ),
                    bottomNavigationBar: BottomAppBar(
                      child: Container(
                        color: Colors.black,
                        height: 80.h,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 13, right: 13),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              Column(
                                children: [
                                  IconButton(
                                    icon: navController.navigationBarIndexValue
                                                .value ==
                                            1
                                        ? Image.asset(
                                            "assets/profileselectedicon.png",
                                            // scale: 4,
                                          )
                                        : Image.asset(
                                            "assets/profileicon.png",
                                            // scale: 4,
                                          ),
                                    onPressed: () {
                                      navController.onItemTaapped(1);
                                    },
                                  ),
                                  Text(
                                    'Profile',
                                    style: urbanistFont(
                                        fontsize: 10,
                                        color: navController
                                                    .navigationBarIndexValue
                                                    .value ==
                                                1
                                            ? Colors.amber
                                            : Colors.grey),
                                  )
                                ],
                              ),
                              Column(
                                children: [
                                  IconButton(
                                    icon: navController.navigationBarIndexValue
                                                .value ==
                                            2
                                        ? Image.asset(
                                            "assets/bookingselected.png",
                                          )
                                        : Image.asset(
                                            "assets/bookingicon.png",
                                          ),
                                    onPressed: () {
                                      navController.onItemTaapped(2);
                                    },
                                  ),
                                  Text(
                                    'Booking',
                                    style: urbanistFont(
                                        fontsize: 10,
                                        color: navController
                                                    .navigationBarIndexValue
                                                    .value ==
                                                2
                                            ? Colors.amber
                                            : Colors.grey),
                                  )
                                ],
                              ),
                              SizedBox(width: 20.w),
                              Column(
                                children: [
                                  IconButton(
                                    icon: navController.navigationBarIndexValue
                                                .value ==
                                            3
                                        ? Image.asset(
                                            "assets/eventselected.png",
                                            // scale: 4,
                                            // color: Colors.orange,
                                          )
                                        : Image.asset(
                                            "assets/eventsicon.png",
                                            // scale: 4,
                                            // color: Colors.orange,
                                          ),
                                    onPressed: () {
                                      navController.onItemTaapped(3);
                                    },
                                  ),
                                  Text(
                                    'Events',
                                    style: urbanistFont(
                                      fontsize: 10,
                                      color: navController
                                                  .navigationBarIndexValue
                                                  .value ==
                                              3
                                          ? Colors.amber
                                          : Colors.grey,
                                    ),
                                  )
                                ],
                              ),
                              Column(
                                children: [
                                  IconButton(
                                    icon: navController.navigationBarIndexValue
                                                .value ==
                                            4
                                        ? Image.asset(
                                            "assets/bookingselected.png",
                                            // scale: 4,
                                            // color: Colors.orange,
                                          )
                                        : Image.asset(
                                            "assets/sessionicon.png",
                                            // scale: 4,
                                            // color: Colors.orange,
                                          ),
                                    onPressed: () {
                                      navController.onItemTaapped(4);
                                    },
                                  ),
                                  Text(
                                    'Sessions',
                                    style: urbanistFont(
                                      fontsize: 10,
                                      color: navController
                                                  .navigationBarIndexValue
                                                  .value ==
                                              4
                                          ? Colors.amber
                                          : Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    // ),
                  ),
                ),
              ),
            );
    });
  }
}

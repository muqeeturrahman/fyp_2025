import 'package:Fate/res/assets/assets_images.dart';
import 'package:Fate/utils/fonts.dart';
import 'package:Fate/view/login/login_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          height: 1.sh,
          width: 1.sw,
          decoration: const BoxDecoration(
            image: DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage(
                AssetsImages.onBoardingBG,
              ),
            ),
          ),
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.center,
            children: [
              20.verticalSpace,
              Container(
                margin: const EdgeInsets.only(right: 5),
                alignment: Alignment.topRight,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.withOpacity(0.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                  ),
                  child: const Text('Skip'),
                ),
              ),
              20.verticalSpace,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Stack(
                  children: [
                    Container(
                      height: 400.dm,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: const Color(0xffcd930b),
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16.0),
                        child: Image.asset(
                          AssetsImages.onBoardingCenterdIMG,
                          height: 475.0,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: Center(
                        child: IconButton(
                          icon: const Icon(Icons.play_arrow,
                              size: 50.0, color: Colors.white),
                          onPressed: () {},
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20.0),
              Text(
                'Lorem Ipsum Dolor \n Sit Amet',
                style: urbanistFont(fontsize: 30, fontweight: FontWeight.w700),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10.0),
              const Text(
                'Interdum et malesuada fames ac ante ipsum primis in faucibus. '
                'Maecenas hendrerit nulla in neque auctor pulvinar.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16.0, color: Color(0xff9E9E9E)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

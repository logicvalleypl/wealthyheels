import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wealthy_heels/utils/app_constant.dart';
import 'package:wealthy_heels/utils/colors.dart';
import 'package:wealthy_heels/views/auth/controllers/login_provider.dart';
import 'package:wealthy_heels/views/auth/login_screen.dart';
import 'package:wealthy_heels/views/home_screen/home_screen.dart';
import '../../utils/images.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNextScreen();
  }

  Future<void> _navigateToNextScreen() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    String token = sp.getString('accessToken') ?? '';

    AppConstant.getUserToken = token;
    print('token here......: ${AppConstant.getUserToken}');

    await Future.delayed(const Duration(milliseconds: 4500));

    if (token != '') {
      // Navigate to HomeScreen if user is logged in
      Get.offAll(() => HomeScreen());
    } else {
      // Navigate to LoginScreen if user is not logged in
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Stack(
        children: [
          /// Centered logo image
          Center(
            child: Image.asset(
              AppImages.wealthy_life,
              height: 150.h, // 22% of typical screen height (~1000px)
              width: 0.91.sw,
              fit: BoxFit.contain,
            ),
          ),

          /// Top-left oval
          Padding(
            padding: const EdgeInsets.only(right: 260),
            child: Align(
              alignment: Alignment.topLeft,
              child: Image.asset(
                AppImages.a,
                height: 113.h,
                width: 120.w,
                fit: BoxFit.contain,
              ),
            ),
          ),

          /// Bottom-right oval
          Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: const EdgeInsets.only(left: 260),
              child: Image.asset(
                AppImages.b,
                height: 113.h,
                width: 120.w,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

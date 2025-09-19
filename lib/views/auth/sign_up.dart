import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:wealthy_heels/views/auth/controllers/register_provider.dart';
import '../../utils/colors.dart';
import '../../utils/images.dart';
import '../Widgets/CustomButton.dart';
import '../Widgets/custom_textfield.dart';
import '../home_screen/home_screen.dart';
import 'login_screen.dart';
import 'verify_auth_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController genderController = TextEditingController();
  final _formKey = GlobalKey<FormState>(); // Added Form key for validation

  @override
  void dispose() {
    emailController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    passwordController.dispose();
    ageController.dispose();
    genderController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return Scaffold(
          backgroundColor: AppColors.white,
          resizeToAvoidBottomInset: false,
          body: SafeArea(
            child: Stack(
              children: [
                Align(
                  alignment: Alignment.bottomLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 259),
                    child: Image.asset(
                      AppImages.c,
                      height: 127.h,
                      width: 122.w,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 22.w),
                  child: SingleChildScrollView(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          SizedBox(height: 30.h),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Padding(
                              padding: EdgeInsets.only(right: 75.w),
                              child: Image.asset(
                                AppImages.wealthy_life,
                                height: 90.h,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          SizedBox(height: 5.h),
                          Text(
                            "Create New Account",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 17.sp,
                            ),
                          ),
                          SizedBox(height: 15.h),
                          CustomTextField(
                            name: 'First Name',
                            controller: firstNameController,
                          ),
                          SizedBox(height: 15.h),
                          CustomTextField(
                            name: 'Last Name',
                            controller: lastNameController,
                          ),
                          SizedBox(height: 15.h),
                          CustomTextField(
                            name: 'Email',
                            controller: emailController,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Email is required';
                              }
                              if (!value.contains('@')) {
                                return 'Please enter a valid email';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 15.h),
                          CustomTextField(
                            name: 'Password',
                            isPassword: true,
                            controller: passwordController,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Password is required';
                              }
                              if (value.length < 6) {
                                return 'Password must be at least 6 characters';
                              }
                              if (!RegExp(r'(?=.*[A-Z])').hasMatch(value)) {
                                return 'Password must contain at least one capital letter';
                              }
                              if (!RegExp(r'(?=.*[0-9])').hasMatch(value)) {
                                return 'Password must contain at least one number';
                              }
                              if (!RegExp(r'(?=.*[!@#$%^&*(),.?":{}|<>])').hasMatch(value)) {
                                return 'Password must contain at least one special character';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 15.h),
                          CustomTextField(
                            name: 'Year of Birth',
                            controller: ageController,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Year of Birth is required';
                              }
                              if (!RegExp(r'^\d+$').hasMatch(value)) {
                                return 'Year of Birth must be a number';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 15.h),
                          CustomTextField(
                            name: 'Gender',
                            controller: genderController,
                          ),
                          SizedBox(height: 15.h),
                          GestureDetector(
                            onTap: () {
                              Get.to(() => LoginScreen());
                            },
                            child: Row(
                              children: [
                                Text.rich(
                                  TextSpan(
                                    text: 'Already have an account ',
                                    style: TextStyle(
                                      color: AppColors.black,
                                      fontSize: 12.sp,

                                    ),
                                    children: [
                                      TextSpan(
                                        text: ' Sign In',
                                        style: TextStyle(
                                          color: Colors.purple,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12.sp,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Spacer(),
                                Consumer<RegisterProvider>(
                                  builder: (context, val, child) {
                                    return CustomButton(
                                      name: ' Sign up',
                                      borderRadius: 12.r,
                                      onTap: () {
                                        if (_formKey.currentState!.validate()) {
                                          // Combine first and last name for registration
                                          // Initiate registration
                                          val.register(
                                            context: context,
                                            firstName: firstNameController.text.trim(),
                                            lastName: lastNameController.text.trim(),
                                            email: emailController.text.trim(),
                                            password: passwordController.text.trim(),
                                            age: ageController.text.trim(),
                                            gender: genderController.text.trim(),
                                          );
                                          // Navigate to VerifyAuthScreen

                                        }
                                      },
                                      height: 48.h,
                                      width: 105.w,
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 25.h),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
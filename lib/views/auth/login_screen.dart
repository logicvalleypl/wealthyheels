import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:wealthy_heels/views/auth/sign_up.dart';
import '../../utils/colors.dart';
import '../../utils/images.dart';
import '../Widgets/CustomButton.dart';
import '../Widgets/custom_textfield.dart';
import '../home_screen/home_screen.dart';
import 'controllers/login_provider.dart';
import 'forgot_password/forget_password.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => Provider.of<LoginProvider>(context, listen: false).getRememberMe(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final loginProvider = Provider.of<LoginProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.white,
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: const EdgeInsets.only(right: 260),
              child: Image.asset(
                AppImages.a,
                height: 113.h,
                width: 120.w,
                fit: BoxFit.contain,
              ),
            ),
          ),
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
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    SizedBox(height: 170.h),
                    Center(
                      child: InkWell(
                        onTap: () {
                          Get.to(() => HomeScreen());
                        },
                        child: Image.asset(
                          AppImages.wealthy_life,
                          height: 100.h,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    SizedBox(height: 80.h),
                    CustomTextField(
                      name: 'Email',
                      controller: loginProvider.emailController,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Email is required';
                        }
                        if (!value.contains('@')) {
                          return 'Enter a valid email';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20.h),
                    CustomTextField(
                      isPassword: true,
                      name: 'Password',
                      controller: loginProvider.passwordController,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Password is required';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 10.h),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: GestureDetector(
                        onTap: () {
                          Get.to(() => const ForgetPassword());
                        },
                        child: const Text("Forgot Password"),
                      ),
                    ),
                    SizedBox(height: 30.h),
                    Consumer<LoginProvider>(
                      builder:
                          (context, provider, child) =>
                              provider.isLogin
                                  ? const Center(
                                    child: CircularProgressIndicator(),
                                  )
                                  : Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      GestureDetector(
                                        onTap: () {
                                          Get.to(() => const SignUpScreen());
                                        },
                                        child: Text(
                                          "Create New Account",
                                          style: TextStyle(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: 100.w,
                                        child: CustomButton(
                                          borderRadius: 12.r,
                                          name: 'Sign In',
                                          onTap: () async {
                                            if (_formKey.currentState!
                                                .validate()) {
                                              await provider.login(
                                                context: context,
                                                email:
                                                    provider
                                                        .emailController
                                                        .text
                                                        .trim(),
                                                password:
                                                    provider
                                                        .passwordController
                                                        .text
                                                        .trim(),
                                              );
                                            }
                                          },
                                          height: 50.h,
                                          width: 105.w,
                                        ),
                                      ),
                                    ],
                                  ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

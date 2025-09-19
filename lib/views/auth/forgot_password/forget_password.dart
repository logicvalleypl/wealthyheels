//
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:provider/provider.dart';
// import 'package:wealthy_heels/views/auth/forgot_password/validation.dart';
// import '../../../utils/colors.dart';
// import '../../Widgets/CustomButton.dart';
// import '../../widgets/custom_textfield.dart';
// import '../controllers/forgot_password_provider.dart';
//
// class ForgetPassword extends StatefulWidget {
//   const ForgetPassword({super.key});
//
//   @override
//   State<ForgetPassword> createState() => _ForgetPasswordState();
// }
//
// class _ForgetPasswordState extends State<ForgetPassword> {
//   final _formKey = GlobalKey<FormState>();
//   TextEditingController emailController = TextEditingController();
//
//   @override
//   void dispose() {
//     emailController.clear();
//     emailController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: AppColors.white,
//         leading: IconButton(onPressed: (){
//           Get.back();
//         }, icon: Icon(Icons.arrow_back_ios, color: AppColors.lilacColor,)),
//       ),
//       backgroundColor: AppColors.white,
//       resizeToAvoidBottomInset: false,
//       body: Container(
//         height: MediaQuery.of(context).size.height,
//         width: double.infinity,
//         child: Form(
//           key: _formKey,
//           child: Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Center(
//                   child: Column(
//                     children: [
//                       const Text(
//                         "Forgot Password",
//                         style: TextStyle(
//                           fontSize: 26,
//                           fontWeight: FontWeight.w500,
//                           fontFamily: 'Poppins_Regular',
//                         ),
//                       ),
//                       const SizedBox(height: 10),
//                       const Padding(
//                         padding: EdgeInsets.symmetric(horizontal: 20.0),
//                         child: Text(
//                           "Forgot your password? Don't worry, we have your back",
//                           style: TextStyle(
//                             fontSize: 12,
//                             fontWeight: FontWeight.w400,
//                             fontFamily: 'Poppins_Regular',
//                           ),
//                           textAlign: TextAlign.center,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 25),
//                 const Padding(
//                   padding: EdgeInsets.only(left: 30),
//                   child: Text(
//                     "Email Address",
//                     style: TextStyle(
//                       fontSize: 12,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 25),
//                   child: Consumer<ForgotPasswordProvider>(
//                     builder: (context, forgotPasswordProvider, child) {
//                       return CustomTextField(
//                         name: "Email",
//                         controller: emailController,
//                         validator: Validation.validateEmail,
//                         isPassword: false,
//                       );
//                     },
//                   ),
//                 ),
//                 const SizedBox(height: 5),
//                 const Padding(
//                   padding: EdgeInsets.only(left: 30, top: 8),
//                   child: Text(
//                     "A link will be sent to your email to reset your password",
//                     style: TextStyle(
//                       fontSize: 12,
//                       fontWeight: FontWeight.w400,
//                       fontFamily: 'Poppins_Regular',
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 25),
//                 GestureDetector(
//                   onTap: () {
//                     if (_formKey.currentState!.validate()) {
//                       Provider.of<ForgotPasswordProvider>(context, listen: false)
//                           .forgotPassword(
//                         email: emailController.text.trim(),
//                         context: context,
//                       )
//                           .then((value) {
//                         emailController.clear();
//                       });
//                     }
//                   },
//
//                   child: Center(
//                     child: CustomButton(
//                       name: "Send OTP",
//                       onTap: () {
//                         if (_formKey.currentState!.validate()) {
//                           Provider.of<ForgotPasswordProvider>(context, listen: false)
//                               .forgotPassword(
//                             email: emailController.text.trim(),
//                             context: context,
//                           ).then((value) {
//                             emailController.clear();
//                           });
//                         }
//                       },
//                       height: 48,
//                       width: MediaQuery.of(context).size.width - 56, // Equivalent to margin: EdgeInsets.symmetric(horizontal: 28)
//                       borderRadius: 18,
//                       fontSize: 16,
//                       isLoading: context.watch<ForgotPasswordProvider>().isForgot,
//                     ),
//                   )
//
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wealthy_heels/views/auth/forgot_password/validation.dart';
import '../../../utils/colors.dart';
import '../../Widgets/CustomButton.dart';
import '../../widgets/custom_textfield.dart';
import '../controllers/forgot_password_provider.dart';

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();

  @override
  void dispose() {
    emailController.clear();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.white,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back_ios, color: AppColors.lilacColor),
        ),
      ),
      backgroundColor: AppColors.white,
      resizeToAvoidBottomInset: false,
      body: SizedBox(
        height: MediaQuery.of(context).size.height,
        width: double.infinity,
        child: Form(
          key: _formKey,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Column(
                    children: [
                      Text(
                        "Forgot Password",
                        style: TextStyle(
                          fontSize: 26.sp,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Poppins_Regular',
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Text(
                          "Forgot your password? ",
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            fontFamily: 'Poppins_Regular',
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Text(
                          "Don't worry, We're here to help you regain access",
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            fontFamily: 'Poppins_Regular',
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 25.h),
                Padding(
                  padding: EdgeInsets.only(left: 30.w),
                  child: Text(
                    "Email Address",
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                SizedBox(height: 4.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 25.w),
                  child: Consumer<ForgotPasswordProvider>(
                    builder: (context, forgotPasswordProvider, child) {
                      return CustomTextField(
                        name: "Email",
                        controller: emailController,
                        validator: Validation.validateEmail,
                        isPassword: false,
                      );
                    },
                  ),
                ),
                SizedBox(height: 5.h),
                Padding(
                  padding: EdgeInsets.only(left: 30.w, top: 8.h),
                  child: Text(
                    "A link will be sent to your email to reset your password",
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Poppins_Regular',
                    ),
                  ),
                ),
                SizedBox(height: 25.h),
                GestureDetector(
                  onTap: () {
                    if (_formKey.currentState!.validate()) {
                      Provider.of<ForgotPasswordProvider>(
                            context,
                            listen: false,
                          )
                          .forgotPassword(
                            email: emailController.text.trim(),
                            context: context,
                          )
                          .then((value) {
                            emailController.clear();
                          });
                    }
                  },
                  child: Center(
                    child: CustomButton(
                      name: "Send OTP",
                      onTap: () {
                        if (_formKey.currentState!.validate()) {
                          Provider.of<ForgotPasswordProvider>(
                                context,
                                listen: false,
                              )
                              .forgotPassword(
                                email: emailController.text.trim(),
                                context: context,
                              )
                              .then((value) {
                                emailController.clear();
                              });
                        }
                      },
                      height: 48.h,
                      width: MediaQuery.of(context).size.width - 56.w,
                      borderRadius: 18.r,
                      fontSize: 16.sp,
                      isLoading:
                          context.watch<ForgotPasswordProvider>().isForgot,
                    ),
                  ),
                ),

                SizedBox(height: 170.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

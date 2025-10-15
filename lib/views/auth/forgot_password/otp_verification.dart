// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:pinput/pinput.dart';
// import 'package:provider/provider.dart';
// import 'package:wealthy_heels/utils/colors.dart';
// import '../controllers/forgot_password_provider.dart';
// import 'update_password.dart';

// // Toast Helper Class
// class FlutterToast {
//   static void toastMessage({required String message, bool isError = false}) {
//     Fluttertoast.showToast(
//       msg: message,
//       toastLength: Toast.LENGTH_SHORT,
//       gravity: ToastGravity.BOTTOM,
//       backgroundColor: isError ? Colors.red : Colors.green,
//       textColor: Colors.white,
//       fontSize: 14.0,
//     );
//   }
// }

// class OTPVerification extends StatefulWidget {
//   final String email;
//   OTPVerification({required this.email, super.key});

//   @override
//   State<OTPVerification> createState() => _OTPVerificationState();
// }

// class _OTPVerificationState extends State<OTPVerification> {
//   final _formKey = GlobalKey<FormState>();
//   TextEditingController otpController = TextEditingController();
//   late PinTheme defaultPinTheme;
//   late PinTheme focusedPinTheme;
//   late PinTheme submittedPinTheme;

//   @override
//   void initState() {
//     super.initState();
//     Future.microtask(
//       () => Provider.of<ForgotPasswordProvider>(
//         context,
//         listen: false,
//       ).startTimer(timer: true),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     defaultPinTheme = PinTheme(
//       width: 40,
//       height: 40,
//       textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(8),
//         border: Border.all(color: AppColors.black),
//       ),
//     );

//     focusedPinTheme = defaultPinTheme.copyWith(
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(8),
//         border: Border.all(color: Colors.white),
//       ),
//     );

//     submittedPinTheme = defaultPinTheme.copyWith(
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(8),
//         border: Border.all(color: Colors.white),
//       ),
//     );

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           "OTP Verification",
//           style: TextStyle(color: AppColors.lilacColor),
//         ),
//         centerTitle: true,
//         backgroundColor: AppColors.white,
//         leading: IconButton(
//           onPressed: () {
//             Get.back();
//           },
//           icon: Icon(Icons.arrow_back_ios, color: AppColors.lilacColor),
//         ),
//       ),
//       backgroundColor: AppColors.white,
//       body: Container(
//         width: double.infinity,
//         height: MediaQuery.of(context).size.height,
//         child: SingleChildScrollView(
//           physics: const NeverScrollableScrollPhysics(),
//           child: Container(
//             padding: const EdgeInsets.symmetric(horizontal: 10),
//             child: Form(
//               key: _formKey,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   SizedBox(height: MediaQuery.of(context).size.height * 0.2),
//                   const Text(
//                     "Check Email",
//                     style: TextStyle(
//                       fontSize: 26,
//                       fontWeight: FontWeight.w500,
//                       fontFamily: 'Poppins_Regular',
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Text(
//                     "Sent to: ${widget.email}",
//                     style: const TextStyle(
//                       fontSize: 12,
//                       fontWeight: FontWeight.w400,
//                       fontFamily: 'Poppins_Regular',
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                   const SizedBox(height: 15),
//                   const Text(
//                     "Check your email, we have sent you the recovery code",
//                     style: TextStyle(
//                       fontSize: 12,
//                       fontWeight: FontWeight.w400,
//                       fontFamily: 'Poppins_Regular',
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                   const SizedBox(height: 50),
//                   Consumer<ForgotPasswordProvider>(
//                     builder: (context, forgotPasswordProvider, child) {
//                       return Pinput(
//                         enabled: true,
//                         controller: otpController,
//                         length: 4,
//                         defaultPinTheme: defaultPinTheme,
//                         focusedPinTheme: focusedPinTheme,
//                         submittedPinTheme: submittedPinTheme,
//                         pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
//                         showCursor: true,
//                         onCompleted: (pin) {
//                           if (pin.length == 4) {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder:
//                                     (context) => UpdatePassword(
//                                       email: widget.email,
//                                       otp: pin,
//                                     ),
//                               ),
//                             );
//                             forgotPasswordProvider.startTimer(timer: false);
//                           } else {
//                             FlutterToast.toastMessage(
//                               message: "OTP is incorrect",
//                               isError: true,
//                             );
//                           }
//                         },
//                       );
//                     },
//                   ),
//                   const SizedBox(height: 25),
//                   Consumer<ForgotPasswordProvider>(
//                     builder: (context, forgotPasswordProvider, child) {
//                       return Text(
//                         "00 : ${forgotPasswordProvider.secondsRemaining.toString()}",
//                         style: const TextStyle(
//                           fontSize: 14,
//                           fontFamily: "Inter",
//                           letterSpacing: 2,
//                           fontWeight: FontWeight.w400,
//                         ),
//                       );
//                     },
//                   ),
//                   const SizedBox(height: 25),
//                   Consumer<ForgotPasswordProvider>(
//                     builder: (context, forgotPasswordProvider, child) {
//                       return forgotPasswordProvider.isTimerRunning
//                           ? const SizedBox()
//                           : GestureDetector(
//                             onTap: () {
//                               if (!forgotPasswordProvider.isTimerRunning) {
//                                 forgotPasswordProvider.forgotPassword(
//                                   context: context,
//                                   email: widget.email,
//                                   requestType: "auth/resendOtp",
//                                 );
//                               } else {
//                                 FlutterToast.toastMessage(
//                                   message: "Please wait, your task is running",
//                                   isError: true,
//                                 );
//                               }
//                             },
//                             // child: RichText(
//                             //   // text: TextSpan(
//                             //   //   text: "Didn't get a code? ",
//                             //   //   style: TextStyle(fontSize: 15, color: AppColors.black),
//                             //   //   children: [
//                             //   //     // TextSpan(
//                             //   //     //   text: "Resend",
//                             //   //     //   style: TextStyle(
//                             //   //     //     fontSize: 15,
//                             //   //     //     fontWeight: FontWeight.bold,
//                             //   //     //   ),
//                             //   //     // )
//                             //   //   ],
//                             //   // ),
//                             // ),
//                           );
//                     },
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import 'package:wealthy_heels/utils/colors.dart';
import '../controllers/forgot_password_provider.dart';
import 'update_password.dart';

// ✅ Toast Helper
class FlutterToast {
  static void toastMessage({required String message, bool isError = false}) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: isError ? Colors.red : Colors.green,
      textColor: Colors.white,
      fontSize: 14.0,
    );
  }
}

class OTPVerification extends StatefulWidget {
  final String email;
  const OTPVerification({required this.email, super.key});

  @override
  State<OTPVerification> createState() => _OTPVerificationState();
}

class _OTPVerificationState extends State<OTPVerification> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController otpController = TextEditingController();

  late PinTheme defaultPinTheme;
  late PinTheme focusedPinTheme;
  late PinTheme submittedPinTheme;

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => Provider.of<ForgotPasswordProvider>(
        context,
        listen: false,
      ).startTimer(timer: true),
    );
  }

  @override
  Widget build(BuildContext context) {
    // ✅ Pinput style setup
    defaultPinTheme = PinTheme(
      width: 40,
      height: 40,
      textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.black),
      ),
    );

    focusedPinTheme = defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.lilacColor, width: 2),
      ),
    );

    submittedPinTheme = defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.lilacColor.withOpacity(0.6)),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "OTP Verification",
          style: TextStyle(color: AppColors.lilacColor),
        ),
        centerTitle: true,
        backgroundColor: AppColors.white,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back_ios, color: AppColors.lilacColor),
        ),
      ),
      backgroundColor: AppColors.white,

      // ✅ Safe Scrollable Layout
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 30),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: MediaQuery.of(context).size.height * 0.2),

                  const Text(
                    "Check Email",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Poppins_Regular',
                    ),
                  ),
                  const SizedBox(height: 10),

                  Text(
                    "Sent to: ${widget.email}",
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Poppins_Regular',
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 15),
                  const Text(
                    "Check your email, we have sent you the recovery code",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Poppins_Regular',
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 50),

                  // ✅ OTP Input
                  Consumer<ForgotPasswordProvider>(
                    builder: (context, forgotPasswordProvider, child) {
                      return Pinput(
                        controller: otpController,
                        length: 4,
                        defaultPinTheme: defaultPinTheme,
                        focusedPinTheme: focusedPinTheme,
                        submittedPinTheme: submittedPinTheme,
                        keyboardType: TextInputType.number,
                        showCursor: true,
                        onCompleted: (pin) {
                          if (pin.length == 4) {
                            forgotPasswordProvider.startTimer(timer: false);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (context) => UpdatePassword(
                                      email: widget.email,
                                      otp: pin,
                                    ),
                              ),
                            );
                          } else {
                            FlutterToast.toastMessage(
                              message: "OTP is incorrect",
                              isError: true,
                            );
                          }
                        },
                      );
                    },
                  ),

                  const SizedBox(height: 25),

                  // ✅ Timer Text
                  Consumer<ForgotPasswordProvider>(
                    builder: (context, forgotPasswordProvider, child) {
                      return Text(
                        "00 : ${forgotPasswordProvider.secondsRemaining.toString().padLeft(2, '0')}",
                        style: const TextStyle(
                          fontSize: 14,
                          fontFamily: "Inter",
                          letterSpacing: 2,
                          fontWeight: FontWeight.w400,
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 25),

                  // ✅ Resend OTP Button
                  Consumer<ForgotPasswordProvider>(
                    builder: (context, forgotPasswordProvider, child) {
                      return forgotPasswordProvider.isTimerRunning
                          ? const SizedBox()
                          : GestureDetector(
                            onTap: () {
                              if (!forgotPasswordProvider.isTimerRunning) {
                                forgotPasswordProvider.forgotPassword(
                                  context: context,
                                  email: widget.email,
                                  requestType: "auth/resendOtp",
                                );
                              } else {
                                FlutterToast.toastMessage(
                                  message: "Please wait, your task is running",
                                  isError: true,
                                );
                              }
                            },
                            child: Text(
                              "Didn't get a code? Resend",
                              style: TextStyle(
                                color: AppColors.lilacColor,
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

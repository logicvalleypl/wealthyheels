// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:wealthy_heels/views/auth/forgot_password/validation.dart';
//
// import '../../../utils/colors.dart';
// import '../../../utils/images.dart';
// import '../controllers/forgot_password_provider.dart';
//
//
// class UpdatePassword extends StatefulWidget {
//   const UpdatePassword({super.key});
//
//   @override
//   State<UpdatePassword> createState() => _UpdatePasswordState();
// }
//
// class _UpdatePasswordState extends State<UpdatePassword> {
//   final _formKey = GlobalKey<FormState>();
//   bool password = true;
//   bool confirmPassword = true;
//
//   @override
//   void initState() {
//     Future.microtask(
//             () => Provider.of<ForgotPasswordProvider>(context, listen: false).clearPassword());
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       resizeToAvoidBottomInset: false,
//       backgroundColor: AppColors.white,
//       body: Container(
//         width: double.infinity,
//         decoration: const BoxDecoration(
//           color: Colors.white,
//
//         ),
//         child: Consumer<ForgotPasswordProvider>(
//           builder: (context, forgotPasswordProvider, child) {
//             return Form(
//               key: _formKey,
//               child: SingleChildScrollView(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                     SizedBox(height: MediaQuery.of(context).size.height * 0.34),
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 40),
//                       child: Column(
//                         children: [
//                           const Text(
//                             "Reset Password",
//                             textAlign: TextAlign.center,
//                             style: TextStyle(
//                                 fontFamily: 'Poppins_Regular',
//                                 fontSize: 26
//                             ),
//                           ),
//                           const SizedBox(height: 16),
//                           const Text(
//                             "Here's a tip: use a combination of numbers, uppercase, lowercase, and special characters",
//                             textAlign: TextAlign.center,
//                             style: TextStyle(
//                                 fontFamily: 'Poppins_Regular',
//                                 fontSize: 12,
//                                 fontWeight: FontWeight.w400,
//                                 color: Colors.white),
//                           ),
//                           const SizedBox(height: 25),
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               const Text(
//                                 "Password",
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.w400,
//                                   fontSize: 12,
//                                   color: Color(0XFF666680),
//                                 ),
//                               ),
//                               const SizedBox(height: 4),
//                               TextFormField(
//                                 validator: Validation.validatePassword,
//                                 obscureText: password,
//                                 controller: forgotPasswordProvider.password,
//                                 style: const TextStyle(color: Color(0XFF666680)),
//                                 decoration: InputDecoration(
//                                   errorMaxLines: 3,
//                                   isDense: true,
//                                   contentPadding: const EdgeInsets.only(left: 20, right: 20),
//                                   hintText: "Password",
//                                   hintStyle: TextStyle(
//                                     fontFamily: 'Poppins_Regular',
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w400,
//                                     color: const Color(0XFF666680).withOpacity(.3),
//                                   ),
//                                   suffixIcon: GestureDetector(
//                                     onTap: () {
//                                       setState(() {
//                                         password = !password;
//                                       });
//                                     },
//                                     child: Icon(
//                                       password ? Icons.lock_open : Icons.lock_rounded,
//                                       color: const Color(0XFF666680).withOpacity(.3),
//                                     ),
//                                   ),
//                                   border: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(16),
//                                       borderSide: BorderSide(
//                                           color: const Color(0XFF4E4E61).withOpacity(.2))),
//                                   focusedBorder: OutlineInputBorder(
//                                     borderRadius: BorderRadius.circular(16),
//                                     borderSide: BorderSide(
//                                         color: const Color(0XFF4E4E61).withOpacity(.2)),
//                                   ),
//                                   enabledBorder: OutlineInputBorder(
//                                     borderRadius: BorderRadius.circular(16),
//                                     borderSide: BorderSide(
//                                         color: const Color(0XFF4E4E61).withOpacity(.2)),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                           const SizedBox(height: 25),
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               const Text(
//                                 "Confirm Password",
//                                 style: TextStyle(
//                                   fontSize: 12,
//                                   color: Color(0XFF666680),
//                                 ),
//                               ),
//                               const SizedBox(height: 4),
//                               TextFormField(
//                                 obscureText: confirmPassword,
//                                 validator: (val) =>
//                                     Validation.validateConfirmPassword(
//                                         val, forgotPasswordProvider.password.text),
//                                 controller: forgotPasswordProvider.confirmPassword,
//                                 style: const TextStyle(color: Color(0XFF666680)),
//                                 decoration: InputDecoration(
//                                   errorMaxLines: 3,
//                                   isDense: true,
//                                   contentPadding: const EdgeInsets.only(left: 20, right: 20),
//                                   hintText: "Confirm Password",
//                                   hintStyle: TextStyle(
//                                     fontFamily: 'Poppins_Regular',
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w400,
//                                     color: const Color(0XFF666680).withOpacity(.3),
//                                   ),
//                                   suffixIcon: GestureDetector(
//                                     onTap: () {
//                                       setState(() {
//                                         confirmPassword = !confirmPassword;
//                                       });
//                                     },
//                                     child: Icon(
//                                       confirmPassword
//                                           ? Icons.lock_open
//                                           : Icons.lock_rounded,
//                                       color: const Color(0XFF666680).withOpacity(.3),
//                                     ),
//                                   ),
//                                   border: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(16),
//                                       borderSide: BorderSide(
//                                           color: Colors.purple.withOpacity(.2))),
//                                   focusedBorder: OutlineInputBorder(
//                                     borderRadius: BorderRadius.circular(16),
//                                     borderSide: BorderSide(
//                                         color: Color(0XFF4E4E61).withOpacity(.2)),
//                                   ),
//                                   enabledBorder: OutlineInputBorder(
//                                     borderRadius: BorderRadius.circular(16),
//                                     borderSide: BorderSide(
//                                         color: const Color(0XFF4E4E61).withOpacity(.2)),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                     const SizedBox(height: 25),
//                     Consumer<ForgotPasswordProvider>(
//                       builder: (context, forgotPasswordProvider, child) {
//                         return GestureDetector(
//                           onTap: () {
//                             if (_formKey.currentState!.validate()) {
//                               if (forgotPasswordProvider.password.text.trim() ==
//                                   forgotPasswordProvider.confirmPassword.text.trim()) {
//                                 forgotPasswordProvider.forgotPassword(context: context);
//                               }
//                             }
//                           },
//                           child: Container(
//                             height: 48,
//                             margin: const EdgeInsets.symmetric(horizontal: 35),
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(40),
//                               border: Border(
//                                   top: BorderSide(color: Colors.white.withOpacity(.5)),
//                                   left: BorderSide(color: Colors.white.withOpacity(.5)),
//                                   bottom: BorderSide.none),
//                               color: AppColors.borderColor,
//                               boxShadow: [
//                                 BoxShadow(
//                                     offset: const Offset(0, 8),
//                                     blurRadius: 25,
//                                     color: const Color(0XFF4F63BE).withOpacity(.5))
//                               ],
//                             ),
//                             child: Center(
//                               child: forgotPasswordProvider.isChangePass
//                                   ? CircularProgressIndicator(color: AppColors.white)
//                                   : const Text(
//                                 "Reset Password",
//                                 style: TextStyle(
//                                     fontSize: 16,
//                                     color: Colors.white,
//                                     fontWeight: FontWeight.w500),
//                               ),
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:provider/provider.dart';
// import 'package:wealthy_heels/views/auth/forgot_password/validation.dart';
// import '../../../utils/colors.dart';
// import '../../Widgets/CustomButton.dart';
// import '../controllers/forgot_password_provider.dart';

// class UpdatePassword extends StatefulWidget {
//   final String email;
//   final String otp;
//   const UpdatePassword({required this.email, required this.otp, super.key});

//   @override
//   State<UpdatePassword> createState() => _UpdatePasswordState();
// }

// class _UpdatePasswordState extends State<UpdatePassword> {
//   final _formKey = GlobalKey<FormState>();
//   bool password = true;
//   bool confirmPassword = true;

//   @override
//   void initState() {
//     Future.microtask(
//             () => Provider.of<ForgotPasswordProvider>(context, listen: false).clearPassword());
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Reset Password", style: TextStyle(color: AppColors.lilacColor),),
//         centerTitle: true,
//         backgroundColor: AppColors.white,
//         leading: IconButton(
//           onPressed: () {
//             Get.back();
//           },
//           icon: Icon(Icons.arrow_back_ios, color: AppColors.lilacColor),
//         ),
//       ),
//       resizeToAvoidBottomInset: false,
//       backgroundColor: AppColors.white,
//       body: Container(
//         width: double.infinity,
//         decoration: const BoxDecoration(
//           color: Colors.white,
//         ),
//         child: Consumer<ForgotPasswordProvider>(
//           builder: (context, forgotPasswordProvider, child) {
//             return Form(
//               key: _formKey,
//               child: SingleChildScrollView(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                     SizedBox(height: MediaQuery.of(context).size.height * 0.10),
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 40),
//                       child: Column(
//                         children: [

//                           // const Text(
//                           //   "Your credential",
//                           //   textAlign: TextAlign.center,
//                           //   style: TextStyle(
//                           //     fontFamily: 'Poppins_Regular',
//                           //     fontSize: 26,
//                           //   ),
//                           // ),

//                           const SizedBox(height: 16),

//                           Text(
//                             "Email: ${widget.email}\nOTP: ${widget.otp}",
//                             textAlign: TextAlign.center,
//                             style: const TextStyle(
//                               fontFamily: 'Poppins_Regular',
//                               fontSize: 14,
//                               color: Colors.black,
//                             ),
//                           ),
//                           const SizedBox(height: 16),
//                           const Text(
//                             "Here's a tip: use a combination of numbers, uppercase, lowercase, and special characters",
//                             textAlign: TextAlign.center,
//                             style: TextStyle(
//                               fontFamily: 'Poppins_Regular',
//                               fontSize: 12,
//                               fontWeight: FontWeight.w400,
//                               color: Color(0XFF666680),
//                             ),
//                           ),
//                           const SizedBox(height: 25),
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               const Text(
//                                 "Password",
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.w400,
//                                   fontSize: 12,
//                                   color: Color(0XFF666680),
//                                 ),
//                               ),
//                               const SizedBox(height: 4),
//                               TextFormField(
//                                 validator: Validation.validatePassword,
//                                 obscureText: password,
//                                 controller: forgotPasswordProvider.password,
//                                 style: const TextStyle(color: Color(0XFF666680)),
//                                 decoration: InputDecoration(
//                                   errorMaxLines: 3,
//                                   isDense: true,
//                                   contentPadding: const EdgeInsets.only(left: 20, right: 20),
//                                   hintText: "Password",
//                                   hintStyle: TextStyle(
//                                     fontFamily: 'Poppins_Regular',
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w400,
//                                     color: const Color(0XFF666680).withOpacity(.3),
//                                   ),
//                                   suffixIcon: GestureDetector(
//                                     onTap: () {
//                                       setState(() {
//                                         password = !password;
//                                       });
//                                     },
//                                     child: Icon(
//                                       password ? Icons.lock_open : Icons.lock_rounded,
//                                       color: const Color(0XFF666680).withOpacity(.3),
//                                     ),
//                                   ),
//                                   border: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(16),
//                                       borderSide: BorderSide(
//                                           color: const Color(0XFF4E4E61).withOpacity(.2))),
//                                   focusedBorder: OutlineInputBorder(
//                                     borderRadius: BorderRadius.circular(16),
//                                     borderSide: BorderSide(
//                                         color: const Color(0XFF4E4E61).withOpacity(.2)),
//                                   ),
//                                   enabledBorder: OutlineInputBorder(
//                                     borderRadius: BorderRadius.circular(16),
//                                     borderSide: BorderSide(
//                                         color: const Color(0XFF4E4E61).withOpacity(.2)),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                           const SizedBox(height: 25),
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               const Text(
//                                 "Confirm Password",
//                                 style: TextStyle(
//                                   fontSize: 12,
//                                   color: Color(0XFF666680),
//                                 ),
//                               ),
//                               const SizedBox(height: 4),
//                               TextFormField(
//                                 obscureText: confirmPassword,
//                                 validator: (val) =>
//                                     Validation.validateConfirmPassword(
//                                         val, forgotPasswordProvider.password.text),
//                                 controller: forgotPasswordProvider.confirmPassword,
//                                 style: const TextStyle(color: Color(0XFF666680)),
//                                 decoration: InputDecoration(
//                                   errorMaxLines: 3,
//                                   isDense: true,
//                                   contentPadding: const EdgeInsets.only(left: 20, right: 20),
//                                   hintText: "Confirm Password",
//                                   hintStyle: TextStyle(
//                                     fontFamily: 'Poppins_Regular',
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w400,
//                                     color: const Color(0XFF666680).withOpacity(.3),
//                                   ),
//                                   suffixIcon: GestureDetector(
//                                     onTap: () {
//                                       setState(() {
//                                         confirmPassword = !confirmPassword;
//                                       });
//                                     },
//                                     child: Icon(
//                                       confirmPassword
//                                           ? Icons.lock_open
//                                           : Icons.lock_rounded,
//                                       color: const Color(0XFF666680).withOpacity(.3),
//                                     ),
//                                   ),
//                                   border: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(16),
//                                       borderSide: BorderSide(
//                                           color: Colors.purple.withOpacity(.2))),
//                                   focusedBorder: OutlineInputBorder(
//                                     borderRadius: BorderRadius.circular(16),
//                                     borderSide: BorderSide(
//                                         color: Color(0XFF4E4E61).withOpacity(.2)),
//                                   ),
//                                   enabledBorder: OutlineInputBorder(
//                                     borderRadius: BorderRadius.circular(16),
//                                     borderSide: BorderSide(
//                                         color: const Color(0XFF4E4E61).withOpacity(.2)),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                     const SizedBox(height: 25),
//                     Consumer<ForgotPasswordProvider>(
//                       builder: (context, forgotPasswordProvider, child) {
//                         return CustomButton(
//                           name: "Reset Password",
//                           onTap: () {
//                             if (_formKey.currentState!.validate()) {
//                               if (forgotPasswordProvider.password.text.trim() ==
//                                   forgotPasswordProvider.confirmPassword.text.trim()) {
//                                 forgotPasswordProvider.updatePassword(
//                                   context: context,
//                                   email: widget.email,
//                                   otp: widget.otp,
//                                   newPassword: forgotPasswordProvider.password.text.trim(),
//                                   confirmPassword:
//                                   forgotPasswordProvider.confirmPassword.text.trim(),
//                                 );
//                               }
//                             }
//                           },
//                           height: 48,
//                           width: MediaQuery.of(context).size.width - 70, // 35 * 2 margin equivalent
//                           borderRadius: 40,
//                           fontSize: 16,
//                           isLoading: forgotPasswordProvider.isChangePass,
//                           textStyle: const TextStyle(
//                             fontSize: 16,
//                             color: Colors.white,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         );
//                       },
//                     )

//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:wealthy_heels/views/auth/forgot_password/validation.dart';
import 'package:wealthy_heels/views/widgets/custom_textfield.dart';
import '../../../utils/colors.dart';
import '../../Widgets/CustomButton.dart';
import '../controllers/forgot_password_provider.dart';

class UpdatePassword extends StatefulWidget {
  final String email;
  final String otp;
  const UpdatePassword({required this.email, required this.otp, super.key});

  @override
  State<UpdatePassword> createState() => _UpdatePasswordState();
}

class _UpdatePasswordState extends State<UpdatePassword> {
  final _formKey = GlobalKey<FormState>();
  bool password = true;
  bool confirmPassword = true;

  @override
  void initState() {
    Future.microtask(
      () =>
          Provider.of<ForgotPasswordProvider>(
            context,
            listen: false,
          ).clearPassword(),
    );
    super.initState();
  }

  /// Custom validator for password
  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Password is required";
    }
    if (value.length < 8) {
      return "Password must be at least 8 characters long";
    }
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return "Password must contain at least one uppercase letter";
    }
    if (!RegExp(r'[!@#\$%^&*(),.?":{}|<>]').hasMatch(value)) {
      return "Password must contain at least one special character";
    }
    return null;
  }

  InputDecoration _inputDecoration(
    String hint,
    bool obscureText,
    VoidCallback onToggle,
  ) {
    return InputDecoration(
      errorMaxLines: 3,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      hintText: hint,
      hintStyle: TextStyle(
        fontFamily: 'Poppins_Regular',
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: AppColors.grey.withOpacity(.6),
      ),
      suffixIcon: GestureDetector(
        onTap: onToggle,
        child: Icon(
          obscureText ? Icons.lock_open : Icons.lock_rounded,
          color: AppColors.grey.withOpacity(.6),
        ),
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.lilacColor), // default lilac
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.lilacColor), // default lilac
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(
          color: Colors.red,
          width: 1.5,
        ), // red when focused
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Reset Password",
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
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.white,
      body: Consumer<ForgotPasswordProvider>(
        builder: (context, forgotPasswordProvider, child) {
          return Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Column(
                  children: [
                    SizedBox(height: MediaQuery.of(context).size.height * 0.08),

                    Text(
                      "Email: ${widget.email}\nOTP: ${widget.otp}",
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontFamily: 'Poppins_Regular',
                        fontSize: 14,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      "Use at least 8 characters, one uppercase letter and one special symbol.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Poppins_Regular',
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: Color(0XFF666680),
                      ),
                    ),
                    const SizedBox(height: 25),

                    /// Password Field
                    Align(
                      alignment: Alignment.centerLeft,
                      child: const Text(
                        "Password",
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                          color: Color(0XFF666680),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    CustomTextField(
                      name: "Password",
                      controller: forgotPasswordProvider.password,
                      validator: _validatePassword,
                      isPassword: true,
                    ),

                    const SizedBox(height: 25),

                    /// Confirm Password Field
                    Align(
                      alignment: Alignment.centerLeft,
                      child: const Text(
                        "Confirm Password",
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0XFF666680),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    CustomTextField(
                      name: "Confirm Password",
                      controller: forgotPasswordProvider.confirmPassword,
                      validator: (val) {
                        if (val == null || val.isEmpty) {
                          return "Please confirm your password";
                        }
                        if (val != forgotPasswordProvider.password.text) {
                          return "Passwords do not match";
                        }
                        return null;
                      },
                      isPassword: true,
                    ),

                    const SizedBox(height: 30),

                    /// Reset Password Button
                    Consumer<ForgotPasswordProvider>(
                      builder: (context, forgotPasswordProvider, child) {
                        return CustomButton(
                          name: "Reset Password",
                          onTap: () {
                            if (_formKey.currentState!.validate()) {
                              if (forgotPasswordProvider.password.text.trim() ==
                                  forgotPasswordProvider.confirmPassword.text
                                      .trim()) {
                                forgotPasswordProvider.updatePassword(
                                  context: context,
                                  email: widget.email,
                                  otp: widget.otp,
                                  newPassword:
                                      forgotPasswordProvider.password.text
                                          .trim(),
                                  confirmPassword:
                                      forgotPasswordProvider
                                          .confirmPassword
                                          .text
                                          .trim(),
                                );
                              }
                            }
                          },
                          height: 48,
                          width: MediaQuery.of(context).size.width - 70,
                          borderRadius: 40,
                          fontSize: 16,
                          isLoading: forgotPasswordProvider.isChangePass,
                          textStyle: const TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

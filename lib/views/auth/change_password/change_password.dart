// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:provider/provider.dart';
// import 'package:wealthy_heels/utils/colors.dart';
// import 'package:wealthy_heels/views/Widgets/CustomButton.dart';
// import '../controllers/change_password_provider.dart';
// import '../forgot_password/validation.dart';
//
// class ChangePassword extends StatefulWidget {
//   const ChangePassword({super.key});
//
//   @override
//   State<ChangePassword> createState() => _ChangePasswordState();
// }
//
// class _ChangePasswordState extends State<ChangePassword> {
//   bool _isOldPasswordVisible = false;
//   bool _isNewPasswordVisible = false;
//   bool _isConfirmPasswordVisible = false;
//
//   final TextEditingController oldPassTextEditingController = TextEditingController();
//   final TextEditingController newPassTextEditingController = TextEditingController();
//   final TextEditingController newConfirmPassTextEditingController = TextEditingController();
//   final _formKey = GlobalKey<FormState>();
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       Provider.of<ChangePasswordProvider>(context, listen: false).updatePasswordStepper('');
//     });
//   }
//
//   Widget _buildPasswordField({
//     required String label,
//     required String hint,
//     required TextEditingController controller,
//     required bool isVisible,
//     required VoidCallback onToggle,
//     required String? Function(String?) validator,
//     void Function(String)? onChanged,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
//           style: const TextStyle(
//             fontWeight: FontWeight.bold,
//             color: AppColors.lilacColor,
//           ),
//         ),
//         const SizedBox(height: 8),
//         TextFormField(
//           controller: controller,
//           obscureText: !isVisible,
//           onChanged: onChanged,
//           validator: validator,
//           style: const TextStyle(color: AppColors.lilacColor),
//           decoration: InputDecoration(
//             hintText: hint,
//             hintStyle: const TextStyle(color: AppColors.lilacColor),
//
//             filled: true,
//              fillColor: AppColors.white, // ✅ Background color set to orange
//
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(10),
//             ),
//
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(10),
//               borderSide: BorderSide(color: AppColors.goldColor, width: 1), // ✅ Not focused
//             ),
//
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(10),
//               borderSide: BorderSide(color: AppColors.pinkColor, width: 1), // ✅ Focused
//             ),
//
//             suffixIcon: IconButton(
//               icon: Icon(
//                 isVisible ? Icons.visibility : Icons.visibility_off,
//                 color: AppColors.lilacColor,
//               ),
//               onPressed: onToggle,
//             ),
//           ),
//         )
//
//
//       ],
//     );
//   }
//
//   Widget _buildStepProgressBar(int level, List<Color> colors) {
//     return Row(
//       children: List.generate(4, (index) {
//         final isActive = index < level;
//         final color = isActive ? colors[level - 1] : Colors.grey.withOpacity(0.3);
//         return Expanded(
//           child: Container(
//             height: 8,
//             margin: const EdgeInsets.symmetric(horizontal: 2),
//             decoration: BoxDecoration(
//               color: color,
//               borderRadius: BorderRadius.circular(100),
//             ),
//           ),
//         );
//       }),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.white,
//       resizeToAvoidBottomInset: false,
//       appBar: AppBar(
//         leading: IconButton(onPressed: (){
//           Get.back();
//
//         }, icon: Icon(Icons.arrow_back_ios)),
//         backgroundColor: AppColors.white,
//         title: const Text(
//           "Change Password",
//           style: TextStyle(color: AppColors.lilacColor),
//
//         ),
//         centerTitle: true,
//         iconTheme: const IconThemeData(color: AppColors.lilacColor),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 38.0, vertical: 20),
//           child: Form(
//             key: _formKey,
//             child: Column(
//               children: [
//                 _buildPasswordField(
//                   label: 'Old Password',
//                   hint: 'Enter old password',
//                   controller: oldPassTextEditingController,
//                   isVisible: _isOldPasswordVisible,
//                   onToggle: () => setState(() => _isOldPasswordVisible = !_isOldPasswordVisible),
//                   validator: Validation.validatePassword,
//                 ),
//                 const SizedBox(height: 24),
//                 _buildPasswordField(
//                   label: 'New Password',
//                   hint: 'Enter new password',
//                   controller: newPassTextEditingController,
//                   isVisible: _isNewPasswordVisible,
//                   onToggle: () => setState(() => _isNewPasswordVisible = !_isNewPasswordVisible),
//                   validator: Validation.validatePassword,
//                 ),
//                 const SizedBox(height: 24),
//                 _buildPasswordField(
//                   label: 'Confirm Password',
//                   hint: 'Confirm new password',
//                   controller: newConfirmPassTextEditingController,
//                   isVisible: _isConfirmPasswordVisible,
//                   onToggle: () => setState(() => _isConfirmPasswordVisible = !_isConfirmPasswordVisible),
//                   validator: (value) => Validation.validateConfirmPassword(
//                     value,
//                     newPassTextEditingController.text,
//                   ),
//                   onChanged: (newValue) {
//                     Provider.of<ChangePasswordProvider>(context, listen: false)
//                         .updatePasswordStepper(newValue);
//                   },
//                 ),
//                 const SizedBox(height: 20),
//                 Consumer<ChangePasswordProvider>(
//                   builder: (context, provider, child) {
//                     return _buildStepProgressBar(provider.strengthLevel, provider.colors);
//                   },
//                 ),
//                 const SizedBox(height: 24),
//                 Consumer<ChangePasswordProvider>(
//                   builder: (context, changePasswordProvider, child) {
//                     return CustomButton(
//                       name: 'Save',
//                       onTap: () {
//                         if (_formKey.currentState!.validate()) {
//                           changePasswordProvider.updatePassword(
//                             context: context,
//                             oldPassword: oldPassTextEditingController.text.trim(),
//                             newPassword: newConfirmPassTextEditingController.text.trim(),
//                           );
//                         }
//                       },
//                       height: 50,
//                       width: double.infinity,
//                       isLoading: changePasswordProvider.isChangePassword,
//
//                     );
//                   },
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   @override
//   void dispose() {
//     oldPassTextEditingController.dispose();
//     newPassTextEditingController.dispose();
//     newConfirmPassTextEditingController.dispose();
//     super.dispose();
//   }
// }

// is code may update nhi kr raha hai passsword ko
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:provider/provider.dart';
// import 'package:wealthy_heels/utils/colors.dart';
// import 'package:wealthy_heels/views/Widgets/CustomButton.dart';
// import '../controllers/change_password_provider.dart';
// import '../forgot_password/validation.dart';

// class ChangePassword extends StatefulWidget {
//   const ChangePassword({super.key});

//   @override
//   State<ChangePassword> createState() => _ChangePasswordState();
// }

// class _ChangePasswordState extends State<ChangePassword> {
//   bool _isOldPasswordVisible = false;
//   bool _isNewPasswordVisible = false;
//   bool _isConfirmPasswordVisible = false;

//   final TextEditingController oldPassTextEditingController =
//       TextEditingController();
//   final TextEditingController newPassTextEditingController =
//       TextEditingController();
//   final TextEditingController newConfirmPassTextEditingController =
//       TextEditingController();
//   final _formKey = GlobalKey<FormState>();

//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       Provider.of<ChangePasswordProvider>(
//         context,
//         listen: false,
//       ).updatePasswordStepper('');
//     });
//   }

//   Widget _buildPasswordField({
//     required String label,
//     required String hint,
//     required TextEditingController controller,
//     required bool isVisible,
//     required VoidCallback onToggle,
//     required String? Function(String?) validator,
//     void Function(String)? onChanged,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
//           style: const TextStyle(
//             fontWeight: FontWeight.bold,
//             color: AppColors.lilacColor,
//           ),
//         ),
//         const SizedBox(height: 8),
//         TextFormField(
//           controller: controller,
//           obscureText: !isVisible,
//           onChanged: onChanged,
//           validator: validator,
//           style: const TextStyle(color: AppColors.lilacColor),
//           decoration: InputDecoration(
//             hintText: hint,
//             hintStyle: const TextStyle(color: AppColors.lilacColor),
//             filled: true,
//             fillColor: AppColors.white,
//             border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(10),
//               borderSide: BorderSide(color: AppColors.goldColor, width: 1),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(10),
//               borderSide: BorderSide(color: AppColors.pinkColor, width: 1),
//             ),
//             suffixIcon: IconButton(
//               icon: Icon(
//                 isVisible ? Icons.visibility : Icons.visibility_off,
//                 color: AppColors.lilacColor,
//               ),
//               onPressed: onToggle,
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildStepProgressBar(int level, List<Color> colors) {
//     return Row(
//       children: List.generate(4, (index) {
//         final isActive = index < level;
//         final color =
//             isActive ? colors[level - 1] : Colors.grey.withOpacity(0.3);
//         return Expanded(
//           child: Container(
//             height: 8,
//             margin: const EdgeInsets.symmetric(horizontal: 2),
//             decoration: BoxDecoration(
//               color: color,
//               borderRadius: BorderRadius.circular(100),
//             ),
//           ),
//         );
//       }),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
//       child: Form(
//         key: _formKey,
//         child: Column(
//           children: [
//             _buildPasswordField(
//               label: 'Old Password',
//               hint: 'Enter old password',
//               controller: oldPassTextEditingController,
//               isVisible: _isOldPasswordVisible,
//               onToggle:
//                   () => setState(
//                     () => _isOldPasswordVisible = !_isOldPasswordVisible,
//                   ),
//               validator: Validation.validatePassword,
//             ),
//             const SizedBox(height: 24),
//             _buildPasswordField(
//               label: 'New Password',
//               hint: 'Enter new password',
//               controller: newPassTextEditingController,
//               isVisible: _isNewPasswordVisible,
//               onToggle:
//                   () => setState(
//                     () => _isNewPasswordVisible = !_isNewPasswordVisible,
//                   ),
//               validator: Validation.validatePassword,
//             ),
//             const SizedBox(height: 24),
//             _buildPasswordField(
//               label: 'Confirm Password',
//               hint: 'Confirm new password',
//               controller: newConfirmPassTextEditingController,
//               isVisible: _isConfirmPasswordVisible,
//               onToggle:
//                   () => setState(
//                     () =>
//                         _isConfirmPasswordVisible = !_isConfirmPasswordVisible,
//                   ),
//               validator:
//                   (value) => Validation.validateConfirmPassword(
//                     value,
//                     newPassTextEditingController.text,
//                   ),
//               onChanged: (newValue) {
//                 Provider.of<ChangePasswordProvider>(
//                   context,
//                   listen: false,
//                 ).updatePasswordStepper(newValue);
//               },
//             ),
//             const SizedBox(height: 20),
//             Consumer<ChangePasswordProvider>(
//               builder: (context, provider, child) {
//                 return _buildStepProgressBar(
//                   provider.strengthLevel,
//                   provider.colors,
//                 );
//               },
//             ),
//             const SizedBox(height: 24),
//             Consumer<ChangePasswordProvider>(
//               builder: (context, changePasswordProvider, child) {
//                 return CustomButton(
//                   name: 'Save',
//                   onTap: () {
//                     if (_formKey.currentState!.validate()) {
//                       changePasswordProvider
//                           .updatePassword(
//                             context: context,
//                             oldPassword:
//                                 oldPassTextEditingController.text.trim(),
//                             newPassword:
//                                 newConfirmPassTextEditingController.text.trim(),
//                           )
//                           .then((_) {});
//                     }
//                   },
//                   height: 50,
//                   width: double.infinity,
//                   isLoading: changePasswordProvider.isChangePassword,
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     oldPassTextEditingController.dispose();
//     newPassTextEditingController.dispose();
//     newConfirmPassTextEditingController.dispose();
//     super.dispose();
//   }
// }

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wealthy_heels/utils/app_constant.dart';
import 'package:wealthy_heels/utils/colors.dart';
import 'package:wealthy_heels/views/Widgets/CustomButton.dart';
import '../controllers/change_password_provider.dart';
import '../forgot_password/validation.dart';

class ChangePassword extends StatefulWidget {
  const ChangePassword({super.key});

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  bool _isOldPasswordVisible = false;
  bool _isNewPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  final TextEditingController oldPassTextEditingController =
      TextEditingController();
  final TextEditingController newPassTextEditingController =
      TextEditingController();
  final TextEditingController newConfirmPassTextEditingController =
      TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final _strengthLevelNotifier = ValueNotifier<int>(0);
  final _debouncer = Debouncer(milliseconds: 500);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      print('Resetting ChangePasswordProvider');
      Provider.of<ChangePasswordProvider>(context, listen: false).reset();
    });
  }

  @override
  void dispose() {
    _debouncer.dispose();
    _strengthLevelNotifier.dispose();
    oldPassTextEditingController.dispose();
    newPassTextEditingController.dispose();
    newConfirmPassTextEditingController.dispose();
    super.dispose();
  }

  void _updatePasswordStrength(String password) {
    print('Updating password strength for: $password');
    int strengthLevel;
    if (password.isEmpty) {
      strengthLevel = 0;
    } else if (password.length < 6) {
      strengthLevel = 1;
    } else if (password.length < 8 || !RegExp(r'[A-Z]').hasMatch(password)) {
      strengthLevel = 2;
    } else if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password)) {
      strengthLevel = 3;
    } else {
      strengthLevel = 4;
    }
    _strengthLevelNotifier.value = strengthLevel;
  }

  Widget _buildPasswordField({
    required String label,
    required String hint,
    required TextEditingController controller,
    required bool isVisible,
    required VoidCallback onToggle,
    required String? Function(String?) validator,
    void Function(String)? onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.lilacColor,
          ),
        ),
        SizedBox(height: 8.h),
        TextFormField(
          controller: controller,
          obscureText: !isVisible,
          onChanged: onChanged,
          validator: validator,
          style: const TextStyle(color: AppColors.lilacColor),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: AppColors.lilacColor),
            filled: true,
            fillColor: AppColors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: const BorderSide(
                color: AppColors.lilacColor,
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: const BorderSide(
                color: AppColors.pinkColor,
                width: 1,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: const BorderSide(color: Colors.red, width: 1),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: const BorderSide(color: Colors.red, width: 1),
            ),
            suffixIcon: IconButton(
              icon: Icon(
                isVisible ? Icons.visibility : Icons.visibility_off,
                color: AppColors.lilacColor,
              ),
              onPressed: onToggle,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStepProgressBar(int level, List<Color> colors) {
    return Row(
      children: List.generate(4, (index) {
        final isActive = index < level;
        final color =
            isActive ? colors[level - 1] : Colors.grey.withOpacity(0.3);
        return Expanded(
          child: Container(
            height: 8.h,
            margin: EdgeInsets.symmetric(horizontal: 2.w),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(100.r),
            ),
          ),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ChangePasswordProvider>(
      context,
      listen: false,
    );
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            _buildPasswordField(
              label: 'Old Password',
              hint: 'Enter old password',
              controller: oldPassTextEditingController,
              isVisible: _isOldPasswordVisible,
              onToggle:
                  () => setState(
                    () => _isOldPasswordVisible = !_isOldPasswordVisible,
                  ),
              validator: Validation.validatePassword,
            ),
            SizedBox(height: 24.h),
            _buildPasswordField(
              label: 'New Password',
              hint: 'Enter new password',
              controller: newPassTextEditingController,
              isVisible: _isNewPasswordVisible,
              onToggle:
                  () => setState(
                    () => _isNewPasswordVisible = !_isNewPasswordVisible,
                  ),
              validator: Validation.validatePassword,
              onChanged:
                  (value) =>
                      _debouncer.run(() => _updatePasswordStrength(value)),
            ),
            SizedBox(height: 24.h),
            _buildPasswordField(
              label: 'Confirm Password',
              hint: 'Confirm new password',
              controller: newConfirmPassTextEditingController,
              isVisible: _isConfirmPasswordVisible,
              onToggle:
                  () => setState(
                    () =>
                        _isConfirmPasswordVisible = !_isConfirmPasswordVisible,
                  ),
              validator:
                  (value) => Validation.validateConfirmPassword(
                    value,
                    newPassTextEditingController.text,
                  ),
              onChanged:
                  (value) =>
                      _debouncer.run(() => _updatePasswordStrength(value)),
            ),
            SizedBox(height: 20.h),
            ValueListenableBuilder<int>(
              valueListenable: _strengthLevelNotifier,
              builder: (context, level, child) {
                return _buildStepProgressBar(level, provider.colors);
              },
            ),
            SizedBox(height: 24.h),
            ValueListenableBuilder<bool>(
              valueListenable: provider.isChangePassword,
              builder: (context, isLoading, child) {
                return CustomButton(
                  name: 'Save',
                  onTap: () async {
                    if (_formKey.currentState!.validate()) {
                      final prefs = await SharedPreferences.getInstance();
                      final token = await AppConstant.getUserToken;
                      print('Retrieved token: $token');
                      if (token.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'No authentication token found. Please log in again.',
                            ),
                          ),
                        );
                        return;
                      }

                      try {
                        await provider.updatePassword(
                          context: context,
                          oldPassword: oldPassTextEditingController.text.trim(),
                          newPassword:
                              newConfirmPassTextEditingController.text.trim(),
                          token: token,
                        );
                        oldPassTextEditingController.clear();
                        newPassTextEditingController.clear();
                        newConfirmPassTextEditingController.clear();
                        _formKey.currentState!.reset();
                        _strengthLevelNotifier.value = 0;
                      } catch (e) {
                        print('Error updating password: $e');
                      }
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please fix the errors in the form'),
                        ),
                      );
                    }
                  },
                  height: 50.h,
                  width: double.infinity,
                  isLoading: isLoading,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class Debouncer {
  final int milliseconds;
  Timer? _timer;

  Debouncer({required this.milliseconds});

  void run(VoidCallback action) {
    _timer?.cancel();
    _timer = Timer(Duration(milliseconds: milliseconds), action);
  }

  void dispose() {
    _timer?.cancel();
  }
}

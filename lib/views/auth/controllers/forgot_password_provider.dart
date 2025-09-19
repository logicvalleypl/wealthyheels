// import 'dart:async';
// import 'dart:developer';
// import 'package:dio/dio.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:get/route_manager.dart';
// import 'package:provider/provider.dart';
// import 'package:wealthy_heels/utils/app_url.dart';
// import 'package:wealthy_heels/utils/colors.dart';
// import 'package:wealthy_heels/views/auth/forgot_password/otp_verification.dart';
// import 'package:wealthy_heels/views/auth/login_screen.dart';
// import 'package:wealthy_heels/views/auth/controllers/login_provider.dart';
// import 'package:wealthy_heels/views/Repo/repo.dart';

// /// FlutterToast Helper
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

// class ForgotPasswordProvider extends ChangeNotifier {
//   final ApiService _apiService = ApiService();
//   TextEditingController emailTextEditingController = TextEditingController();
//   TextEditingController password = TextEditingController();
//   TextEditingController confirmPassword = TextEditingController();

//   void clearPassword() {
//     password.clear();
//     confirmPassword.clear();
//     notifyListeners();
//   }

//   bool isForgot = false;
//   void _loginLoading({required bool load}) {
//     isForgot = load;
//     notifyListeners();
//   }

//   int secondsRemaining = 60;
//   bool isTimerRunning = false;
//   Timer? _timer;

//   void startTimer({required bool timer}) {
//     if (timer == true) {
//       if (_timer != null) {
//         _timer!.cancel();
//       }
//       secondsRemaining = 60;
//       isTimerRunning = true;
//       notifyListeners();
//       _timer = Timer.periodic(Duration(seconds: 1), (Timer timer) {
//         if (secondsRemaining > 0) {
//           secondsRemaining--;
//           notifyListeners();
//         } else {
//           _timer!.cancel();
//           isTimerRunning = false;
//           notifyListeners();
//         }
//       });
//     } else {
//       if (_timer != null) {
//         _timer!.cancel();
//         isTimerRunning = false;
//         secondsRemaining = 0;
//         notifyListeners();
//       }
//     }
//   }

//   Future<void> forgotPassword({
//     required BuildContext context,
//     String? email,
//     String? requestType,
//   }) async {
//     if (email != null) {
//       emailTextEditingController.text = email;
//     }
//     var body = {'email': email ?? emailTextEditingController.text.trim()};
//     _loginLoading(load: true);
//     if (kDebugMode) {
//       print("Request body: $body");
//     }
//     try {
//       String url =
//           requestType != null ? AppUrl.resendOtp : AppUrl.forgotPassword;
//       Response response = await _apiService.forgotPassword(
//         params: body,
//         url: url,
//       );
//       if (response.statusCode == 200) {
//         Provider.of<LoginProvider>(context, listen: false).clearPassword();
//         _loginLoading(load: false);
//         FlutterToast.toastMessage(message: response.data['message'].toString());
//         startTimer(timer: true);
//         if (requestType == null) {
//           Get.to(
//             () =>
//                 OTPVerification(email: emailTextEditingController.text.trim()),
//           );
//         }
//       } else {
//         _loginLoading(load: false);
//         FlutterToast.toastMessage(
//           message: response.data['message']?.toString() ?? 'Unknown error',
//           isError: true,
//         );
//       }
//     } on DioException catch (error) {
//       _loginLoading(load: false);
//       String errorMessage = 'Failed to send recovery link';
//       if (error.response != null) {
//         errorMessage =
//             error.response!.data['message']?.toString() ??
//             error.message ??
//             'Unknown error';
//       }
//       FlutterToast.toastMessage(message: errorMessage, isError: true);
//       if (kDebugMode) {
//         print("Error in forgotPassword: $error");
//       }
//     }
//   }

//   bool isChangePass = false;
//   void _ChangePassLoading({required bool load}) {
//     isChangePass = load;
//     notifyListeners();
//   }

//   Future<void> updatePassword({
//     required BuildContext context,
//     required String email,
//     required String otp,
//     required String newPassword,
//     required String confirmPassword,
//   }) async {
//     _ChangePassLoading(load: true);
//     if (kDebugMode) {
//       log(
//         "Update Password params: email=$email, otp=$otp, newPassword=$newPassword, confirmPassword=$confirmPassword",
//       );
//     }
//     try {
//       final response = await _apiService.updatePassword(
//         email: email,
//         verificationCode: otp,
//         newPassword: newPassword,
//         newPasswordConfirmation: confirmPassword,
//       );
//       if (response.statusCode == 200) {
//         _ChangePassLoading(load: false);
//         // FlutterToast.toastMessage(message: response.data['message'] ?? 'Password updated successfully');
//         Get.snackbar(
//           'Success',
//           'Update Password Successfully',
//           snackPosition: SnackPosition.BOTTOM,
//           backgroundColor: AppColors.lilacColor,
//           colorText: Colors.white,
//           duration: Duration(seconds: 2),
//         );
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => const LoginScreen()),
//         );
//       } else if (response.statusCode == 404) {
//         _ChangePassLoading(load: false);
//         FlutterToast.toastMessage(message: 'Invalid OTP', isError: true);
//       } else {
//         _ChangePassLoading(load: false);
//         FlutterToast.toastMessage(
//           message: response.data['message']?.toString() ?? 'Unknown error',
//           isError: true,
//         );
//       }
//     } on DioException catch (error) {
//       _ChangePassLoading(load: false);
//       String errorMessage = 'Failed to update password';
//       if (error.response != null) {
//         if (error.response!.statusCode == 404) {
//           errorMessage = 'Invalid OTP';
//         } else {
//           errorMessage =
//               error.response!.data['message']?.toString() ??
//               error.message ??
//               'Unknown error';
//         }
//       }
//       FlutterToast.toastMessage(message: errorMessage, isError: true);
//       if (kDebugMode) {
//         log("Error in updatePassword: $error");
//       }
//     }
//   }
// }

import 'dart:async';
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:provider/provider.dart';
import 'package:wealthy_heels/utils/app_url.dart';
import 'package:wealthy_heels/utils/colors.dart';
import 'package:wealthy_heels/views/auth/forgot_password/otp_verification.dart';
import 'package:wealthy_heels/views/auth/login_screen.dart';
import 'package:wealthy_heels/views/auth/controllers/login_provider.dart';
import 'package:wealthy_heels/views/Repo/repo.dart';

class ForgotPasswordProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  TextEditingController emailTextEditingController = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController confirmPassword = TextEditingController();

  void clearPassword() {
    password.clear();
    confirmPassword.clear();
    notifyListeners();
  }

  bool isForgot = false;
  void _loginLoading({required bool load}) {
    isForgot = load;
    notifyListeners();
  }

  int secondsRemaining = 60;
  bool isTimerRunning = false;
  Timer? _timer;

  void startTimer({required bool timer}) {
    if (timer == true) {
      _timer?.cancel();
      secondsRemaining = 60;
      isTimerRunning = true;
      notifyListeners();

      _timer = Timer.periodic(const Duration(seconds: 1), (Timer timer) {
        if (secondsRemaining > 0) {
          secondsRemaining--;
          notifyListeners();
        } else {
          _timer?.cancel();
          isTimerRunning = false;
          notifyListeners();
        }
      });
    } else {
      _timer?.cancel();
      isTimerRunning = false;
      secondsRemaining = 0;
      notifyListeners();
    }
  }

  Future<void> forgotPassword({
    required BuildContext context,
    String? email,
    String? requestType,
  }) async {
    if (email != null) {
      emailTextEditingController.text = email;
    }
    var body = {'email': email ?? emailTextEditingController.text.trim()};
    _loginLoading(load: true);

    if (kDebugMode) {
      print("Request body: $body");
    }

    try {
      String url =
          requestType != null ? AppUrl.resendOtp : AppUrl.forgotPassword;

      Response response = await _apiService.forgotPassword(
        params: body,
        url: url,
      );

      if (response.statusCode == 200) {
        Provider.of<LoginProvider>(context, listen: false).clearPassword();
        _loginLoading(load: false);

        // Success snackbar
        Get.snackbar(
          'Success',
          response.data['message'].toString(),
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.lilacColor,
          colorText: Colors.white,
          duration: const Duration(seconds: 2),
        );

        startTimer(timer: true);
        if (requestType == null) {
          Get.to(
            () =>
                OTPVerification(email: emailTextEditingController.text.trim()),
          );
        }
      } else {
        _loginLoading(load: false);

        Get.snackbar(
          'Error',
          response.data['message']?.toString() ?? 'Unknown error',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
          duration: const Duration(seconds: 2),
        );
      }
    } on DioException catch (error) {
      _loginLoading(load: false);
      String errorMessage = 'Failed to send recovery link';

      if (error.response != null) {
        if (error.response!.statusCode == 404) {
          errorMessage = 'Email not found. Please register first.';
        } else {
          errorMessage =
              error.response!.data['message']?.toString() ??
              error.message ??
              'Unknown error';
        }
      }

      // Show error in snackbar
      Get.snackbar(
        'Error',
        errorMessage,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );

      if (kDebugMode) {
        print("Error in forgotPassword: $error");
      }
    }
  }

  bool isChangePass = false;
  void _ChangePassLoading({required bool load}) {
    isChangePass = load;
    notifyListeners();
  }

  Future<void> updatePassword({
    required BuildContext context,
    required String email,
    required String otp,
    required String newPassword,
    required String confirmPassword,
  }) async {
    _ChangePassLoading(load: true);

    if (kDebugMode) {
      log(
        "Update Password params: email=$email, otp=$otp, newPassword=$newPassword, confirmPassword=$confirmPassword",
      );
    }

    try {
      final response = await _apiService.updatePassword(
        email: email,
        verificationCode: otp,
        newPassword: newPassword,
        newPasswordConfirmation: confirmPassword,
      );

      if (response.statusCode == 200) {
        _ChangePassLoading(load: false);

        // Success snackbar
        Get.snackbar(
          'Success',
          'Update Password Successfully',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.lilacColor,
          colorText: Colors.white,
          duration: const Duration(seconds: 2),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginScreen()),
        );
      } else if (response.statusCode == 404) {
        _ChangePassLoading(load: false);

        Get.snackbar(
          'Error',
          'Invalid OTP',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
          duration: const Duration(seconds: 2),
        );
      } else {
        _ChangePassLoading(load: false);

        Get.snackbar(
          'Error',
          response.data['message']?.toString() ?? 'Unknown error',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
          duration: const Duration(seconds: 2),
        );
      }
    } on DioException catch (error) {
      _ChangePassLoading(load: false);
      String errorMessage = 'Failed to update password';

      if (error.response != null) {
        if (error.response!.statusCode == 404) {
          errorMessage = 'Invalid OTP';
        } else {
          errorMessage =
              error.response!.data['message']?.toString() ??
              error.message ??
              'Unknown error';
        }
      }

      // Show error snackbar
      Get.snackbar(
        'Error',
        errorMessage,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );

      if (kDebugMode) {
        log("Error in updatePassword: $error");
      }
    }
  }
}

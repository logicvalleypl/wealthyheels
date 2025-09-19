import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
import 'package:wealthy_heels/utils/app_constant.dart';
import 'package:wealthy_heels/utils/colors.dart';
import 'package:wealthy_heels/views/Repo/repo.dart';
import 'package:wealthy_heels/views/auth/login_screen.dart';

class ChangePasswordProvider with ChangeNotifier {
  final ValueNotifier<bool> isChangePassword = ValueNotifier<bool>(false);
  final List<Color> colors = [
    Colors.red,
    Colors.orange,
    Colors.yellow,
    Colors.green,
  ];

  void reset() {
    isChangePassword.value = false;
  }

  Future<void> updatePassword({
    required BuildContext context,
    required String oldPassword,
    required String newPassword,
    required String token,
  }) async {
    isChangePassword.value = true;

    try {
      final formData = FormData.fromMap({
        'old_password': oldPassword,
        'new_password': newPassword,
        'new_password_confirmation': newPassword,
      });

      final response = await ApiService().changePasswordToNewPass(
        params: formData,
      );

      if (response.statusCode == 200 || response.statusCode == 302) {
        Get.snackbar(
          'Success',
          'Password Update Successfully',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.lilacColor,
          colorText: Colors.white,
          duration: Duration(seconds: 2),
        );
        await AppConstant.clearUserToken();
        Get.to(
          () => const LoginScreen(),
          transition: Transition.rightToLeft,
          duration: const Duration(milliseconds: 500),
        );
      } else {
        final errorMsg =
            response.data['message'] ?? 'Failed to update password';
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(errorMsg)));
      }
    } on DioException catch (e) {
      String errorMsg = 'An error occurred. Please try again.';
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.connectionError) {
        errorMsg =
            'Server not reachable. Check your internet or contact support.';
      } else if (e.response != null) {
        errorMsg = e.response?.data['message'] ?? 'Unknown server error';
      }
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(errorMsg)));
      rethrow;
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Unexpected error: $e')));
      rethrow;
    } finally {
      isChangePassword.value = false;
    }
  }
}

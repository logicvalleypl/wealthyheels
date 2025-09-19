import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wealthy_heels/views/home_screen/home_screen.dart';
import '../../../model/login_model.dart';
import '../../../utils/app_constant.dart';
import '../../../utils/colors.dart';
import '../../Repo/repo.dart';

class LoginProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  LoginModel? loginResponseModel;
  bool isLogin = false;
  String? emailError; // Track email error
  String? passwordError; // Track password error

  void _loginLoading({required bool load}) {
    isLogin = load;
    notifyListeners();
  }

  void _setEmailError(String? error) {
    emailError = error;
    notifyListeners();
  }

  void _setPasswordError(String? error) {
    passwordError = error;
    notifyListeners();
  }

  Future<void> login({
    required BuildContext context,
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    var body = {"email": email, "password": password};

    _loginLoading(load: true);
    _setEmailError(null); // Clear previous errors
    _setPasswordError(null);

    try {
      Response response = await _apiService.login(params: body);
      if (response.statusCode == 200) {
        _loginLoading(load: false);
        loginResponseModel = LoginModel.fromJson(response.data);

        // Set AppConstant values
        AppConstant.getUserID =
            loginResponseModel?.data?.userId.toString() ?? '';
        AppConstant.getUserToken = loginResponseModel?.data?.token ?? '';

        await prefs.setString('accessToken', AppConstant.getUserToken);

        debugPrint('token ifrom response...: ${AppConstant.getUserToken}');

        // Clear controllers
        emailController.clear();
        passwordController.clear();

        // Show success toast
        Get.snackbar(
          'Success',
          'Login successfully',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.lilacColor,
          colorText: Colors.white,
          duration: Duration(seconds: 2),
        );

        // Navigate to home
        Get.offAll(() => HomeScreen());
        notifyListeners();
      } else {
        _loginLoading(load: false);
        // Handle non-200 responses
        _handleErrorResponse(response);
      }
    } catch (error, strace) {
      _loginLoading(load: false);
      log("Login error: ${error.toString()}");
      log("strace error: ${strace.toString()}");
      Get.snackbar(
        'Error',
        'Login Failed, Incorrect Credentials Provided!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.lilacColor,
        colorText: Colors.white,
      );
    }
  }

  void _handleErrorResponse(Response response) {
    try {
      final data = response.data;
      String? errorMessage;

      if (response.statusCode == 401) {
        if (data is Map && data.containsKey('message')) {
          errorMessage = data['message'].toString().toLowerCase();
          if (errorMessage.contains('email')) {
            _setEmailError('Email is invalid');
          } else if (errorMessage.contains('password')) {
            _setPasswordError('Password is incorrect');
          } else {
            _setEmailError('Email is invalid');
            _setPasswordError('Password is incorrect');
          }
        } else {
          _setEmailError('Email is invalid');
          _setPasswordError('Password is incorrect');
        }
      } else {
        errorMessage = 'Login failed. Please try again.';
        Get.snackbar(
          'Error',
          errorMessage,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.lilacColor,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      log("Error parsing response: $e");
      Get.snackbar(
        'Error',
        'An unexpected error occurred.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.lilacColor,
        colorText: Colors.white,
      );
    }
  }

  Future<void> storeCookies({
    required String token,
    required String refreshToken,
  }) async {
    AppConstant.getUserToken = token.toString();
    AppConstant.getUserRefresh = refreshToken.toString();
    // Save tokens to SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('accessToken', token);
    await prefs.setString('refreshToken', refreshToken);
    notifyListeners();
  }

  Future<void> storeRememberMe({
    required String email,
    required String password,
  }) async {
    print('email here...: $email');
    print('password here...: $password');
    // Save credentials to SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('email', email);
    await prefs.setString('password', password);
    await prefs.setBool('isLoggedIn', true);
    notifyListeners();
  }

  Future<void> getRememberMe() async {
    final prefs = await SharedPreferences.getInstance();
    final email = prefs.getString('email') ?? '';
    final password = prefs.getString('password') ?? '';
    emailController.text = email;
    passwordController.text = password;
    notifyListeners();
  }

  Future<bool> checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    // print("Token from SharedPreferences: ${prefs.getString('accessToken')}");
    return prefs.getBool('isLoggedIn') ?? false;
  }

  Future<void> clearPassword() async {
    passwordController.clear();
    notifyListeners();
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear(); // Clear all stored preferences
    emailController.clear();
    passwordController.clear();
    AppConstant.getUserID = '';
    AppConstant.getUserToken = '';
    AppConstant.getUserRefresh = '';
    notifyListeners();
  }
}

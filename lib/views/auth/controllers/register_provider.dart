import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:wealthy_heels/utils/colors.dart';
import 'package:wealthy_heels/views/auth/verify_auth_screen.dart';
import '../../Repo/repo.dart';
import '../login_screen.dart';

class RegisterProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  bool isRegister = false;

  void _loginLoading({required bool load}) {
    isRegister = load;
    notifyListeners();
  }

  Future<bool> register({
    required BuildContext context,
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String age,
    required String gender,
  }) async {
    var body = {
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'user_type': '2',
      'password': password,
      'gender': gender,
      'age': age,
    };
    _loginLoading(load: true);
    try {
      Response response = await _apiService.register(params: body);
      if (response.statusCode == 200) {
        _loginLoading(load: false);
        Fluttertoast.showToast(
          msg: "OTP sent to your email",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.lilacColor,
          textColor: Colors.white,
          fontSize: 16.0,
        );
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => VerifyAuthScreen(email: email),
          ),
        );
        _password = '';
        _strengthLevel = 0;
        notifyListeners();
        return true;
      } else if (response.statusCode == 404) {
        _loginLoading(load: false);
        Fluttertoast.showToast(
          msg: "Account already exists, kindly login",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.lilacColor,
          textColor: Colors.white,
          fontSize: 16.0,
        );
        return false;
      } else {
        _loginLoading(load: false);
        return false;
      }
    } catch (error) {
      _loginLoading(load: false);
      String errorMessage = "Error: ${error.toString()}";
      if (error is DioException && error.response?.statusCode == 404) {
        errorMessage = "Account already exists, kindly login";
      }
      Fluttertoast.showToast(
        msg: errorMessage,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.lilacColor,
        textColor: Colors.white,
        fontSize: 16.0,
      );
      return false;
    }
  }

  /// Verification
  int secondsRemaining = 60;
  bool isTimerRunning = false;
  Timer? _timer;

  void startInTimer() {
    if (_timer != null) _timer!.cancel();
    secondsRemaining = 60;
    isTimerRunning = true;
    notifyListeners();

    _timer = Timer.periodic(const Duration(seconds: 1), (Timer timer) {
      if (secondsRemaining > 0) {
        secondsRemaining--;
        notifyListeners();
      } else {
        _timer!.cancel();
        isTimerRunning = false;
        notifyListeners();
      }
    });
  }

  void stopTimer() {
    if (_timer != null) _timer!.cancel();
    isTimerRunning = false;
    secondsRemaining = 0;
    notifyListeners();
  }

  Future<void> verifyOtp({
    required BuildContext context,
    required String email,
    required String otp,
  }) async {
    var body = FormData.fromMap({
      'email': email.trim(),
      'verification_code': otp,
    });

    _loginLoading(load: true);
    try {
      Response response = await _apiService.verifyOtp(params: body);
      if (response.statusCode == 200) {
        _loginLoading(load: false);
        ScaffoldMessenger.of(context).showSnackBar(
           SnackBar(
            content: Text("Account created successfully", style: TextStyle(color: AppColors.white),),
            backgroundColor: AppColors.lilacColor,
          ),
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LoginScreen()),
        );
      } else {
        _loginLoading(load: false);
        ScaffoldMessenger.of(context).showSnackBar(
           SnackBar(
            content: Text("Incorrect OTP, please try again", style: TextStyle(color:AppColors.white),),
            backgroundColor: AppColors.lilacColor,
          ),
        );

      }
    } catch (error) {
      _loginLoading(load: false);
      ScaffoldMessenger.of(context).showSnackBar(
         SnackBar(
          content: Text("Incorrect OTP, please try again", style: TextStyle(color: AppColors.white),),
          backgroundColor: AppColors.lilacColor,
        ),
      );
    }
  }

  Future<void> resendOtp({
    required BuildContext context,
    required String email,
  }) async {
    isResendLoading = true;
    notifyListeners();
    try {
      Response response = await _apiService.resendOtp(params: {'email': email});
      if (response.statusCode == 200) {
        isResendLoading = false;
        notifyListeners();
        Fluttertoast.showToast(
          msg: "OTP resent successfully",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.lilacColor,
          textColor: Colors.white,
          fontSize: 16.0,
        );
        startInTimer();
      } else {
        isResendLoading = false;
        notifyListeners();
        Fluttertoast.showToast(
          msg: "Failed to resend OTP",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.lilacColor,
          textColor: Colors.white,
          fontSize: 16.0,
        );
      }
    } catch (error) {
      isResendLoading = false;
      notifyListeners();
      Fluttertoast.showToast(
        msg: "Error: ${error.toString()}",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.lilacColor,
        textColor: Colors.white,
        fontSize: 16.0,
      );
    }
  }

  bool isResendLoading = false;

  /// Password strength
  String _password = '';
  int _strengthLevel = 0;

  final List<Color> _colors = [
    const Color(0xFFFF0000),
    const Color(0xFFFFA500),
    const Color(0xFFFFFF00),
    const Color(0xFF00FF00),
  ];

  String get password => _password;
  int get strengthLevel => _strengthLevel;
  List<Color> get colors => _colors;

  void updatePassword(String value) {
    _password = value;
    _strengthLevel = _calculatePasswordStrength(_password);
    notifyListeners();
  }

  int _calculatePasswordStrength(String password) {
    int strength = 0;
    if (password.length >= 8) strength++;
    if (password.contains(RegExp(r'[A-Z]'))) strength++;
    if (password.contains(RegExp(r'[0-9]'))) strength++;
    if (password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) strength++;
    return strength;
  }
}


import 'dart:developer';
import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wealthy_heels/utils/colors.dart';
import 'package:wealthy_heels/views/profile/profile.dart';
import '../../../model/session_model.dart';
import '../../Repo/repo.dart';

/// Provider to manage sessions and bookings.
class SessionProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  SessionModel? sessionModel;
  SessionModel? bookedSessions;
  bool isLoading = false;
  String? errorMessage;
  String? successMessage;
  String? selectedCategoryName;

  void initializeCategories() {
    selectedCategoryName = 'All Sessions';
    notifyListeners();
  }

  void setSelectedCategory(int? categoryId, String categoryName) {
    selectedCategoryName = categoryName;
    notifyListeners();
  }

  String get currentCategoryName => selectedCategoryName ?? 'All Sessions';

  Future<void> fetchSessions({
    required BuildContext context,
    required String startDate,
    required String endDate,
  }) async {
    final start = DateTime.parse(startDate);
    final end = DateTime.parse(endDate);
    final sameDay = startDate == endDate;
    final oneDayRange = end.difference(start).inDays == 1;

    if (!sameDay && !oneDayRange) {
      sessionModel = null;
      errorMessage = 'Sessions can only be viewed for a single date or a one-day range.';
      isLoading = false;
      notifyListeners();
      Get.snackbar('Error', errorMessage!, snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.lilacColor, colorText: AppColors.white);
      return;
    }

    isLoading = true;
    errorMessage = null;
    sessionModel = null;
    notifyListeners();

    try {
      final dio.Response response = await _apiService.getSessionMethod(startDate: startDate, endDate: endDate);
      log('Fetch sessions response: ${response.data}');
      if (response.statusCode == 200) {
        sessionModel = SessionModel.fromJson(response.data);
        if (sessionModel?.responseCode != 201) {
          errorMessage = sessionModel?.responseText ?? 'Failed to load sessions';
          Get.snackbar('Error', errorMessage!, snackPosition: SnackPosition.BOTTOM,
              backgroundColor: AppColors.lilacColor, colorText: AppColors.white);
        }
      } else {
        errorMessage = 'Failed to load sessions. Status: ${response.statusCode}';
        Get.snackbar('Error', errorMessage!, snackPosition: SnackPosition.BOTTOM,
            backgroundColor: AppColors.lilacColor, colorText: AppColors.white);
      }
    } on dio.DioException catch (err) {
      log("Session fetch error: ${err.message}");
      errorMessage = _handleDioError(err);
      Get.snackbar('Error', errorMessage!, snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.lilacColor, colorText: AppColors.white);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> bookSessions({
    required BuildContext context,
    required List<int> sessionIds,
    required String startDate,
    required String endDate,
  }) async {
    final start = DateTime.parse(startDate);
    final end = DateTime.parse(endDate);
    final sameDay = startDate == endDate;
    final oneDayRange = end.difference(start).inDays == 1;

    if (!sameDay && !oneDayRange) {
      errorMessage = 'Booking is only allowed for a single date or a one-day range.';
      Get.snackbar('Error', errorMessage!, snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.lilacColor, colorText: AppColors.white);
      notifyListeners();
      return;
    }

    if (sessionIds.isEmpty) {
      errorMessage = 'No sessions selected for booking.';
      Get.snackbar('Error', errorMessage!, snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.lilacColor, colorText: AppColors.white);
      notifyListeners();
      return;
    }

    isLoading = true;
    errorMessage = null;
    successMessage = null;
    notifyListeners();

    try {
      bool allBooked = true;
      for (var sessionId in sessionIds) {
        log('Booking session ID: $sessionId');
        final response = await _apiService.bookSessionMethod(sessionId: sessionId.toString());
        log('Book response: ${response.data}');
        if (response.statusCode == 200) {
          final resModel = SessionModel.fromJson(response.data);
          if (resModel.responseCode != 201) {
            allBooked = false;
            errorMessage = resModel.responseText ?? 'Failed to book session $sessionId';
            Get.snackbar('Error', errorMessage!, snackPosition: SnackPosition.BOTTOM,
                backgroundColor: AppColors.lilacColor, colorText: AppColors.white);
            break;
          }
        } else {
          allBooked = false;
          errorMessage = 'Failed to book session $sessionId. Status: ${response.statusCode}';
          Get.snackbar('Error', errorMessage!, snackPosition: SnackPosition.BOTTOM,
              backgroundColor: AppColors.lilacColor, colorText: AppColors.white);
          break;
        }
      }

      if (allBooked) {
        successMessage = 'All sessions booked successfully';
        Get.snackbar('Success', successMessage!, snackPosition: SnackPosition.BOTTOM,
            backgroundColor: AppColors.lilacColor, colorText: AppColors.white);
        await fetchSessions(context: context, startDate: startDate, endDate: endDate);
        await fetchBookedSessions();
        Get.to(() => ProfileScreen());
      }
    } on dio.DioException catch (err) {
      log("Booking error: ${err.message}");
      errorMessage = _handleDioError(err);
      if (err.response?.statusCode == 404) {
        errorMessage = 'Book a cancelled session again';
      }
      Get.snackbar('Error', errorMessage!, snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.lilacColor, colorText: AppColors.white);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchBookedSessions() async {
    isLoading = true;
    errorMessage = null;
    successMessage = null;
    bookedSessions = null;
    notifyListeners();

    try {
      final response = await _apiService.getBookedSessions();
      log('Booked sessions response: ${response.data}');
      if (response.statusCode == 200) {
        bookedSessions = SessionModel.fromJson(response.data);
        if (bookedSessions?.responseCode != 201) {
          errorMessage = bookedSessions?.responseText ?? 'Failed to fetch booked sessions';
          Get.snackbar('Error', errorMessage!, snackPosition: SnackPosition.BOTTOM,
              backgroundColor: AppColors.lilacColor, colorText: AppColors.white);
        }
      } else {
        errorMessage = 'Failed to fetch booked sessions. Status: ${response.statusCode}';
        Get.snackbar('Error', errorMessage!, snackPosition: SnackPosition.BOTTOM,
            backgroundColor: AppColors.lilacColor, colorText: AppColors.white);
      }
    } on dio.DioException catch (err) {
      log("Booked fetch error: ${err.message}");
      errorMessage = _handleDioError(err);
      Get.snackbar('Error', errorMessage!, snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.lilacColor, colorText: AppColors.white);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> cancelBooking(String bookingId) async {
    isLoading = true;
    errorMessage = null;
    successMessage = null;
    notifyListeners();

    try {
      final response = await _apiService.cancelBooking(bookingId: bookingId);
      log('Cancel response: ${response.data}');
      if (response.statusCode == 200) {
        final resModel = SessionModel.fromJson(response.data);
        if (resModel.responseCode == 201) {
          successMessage = 'Cancelled the session successfully';
          Get.snackbar('Success', successMessage!, snackPosition: SnackPosition.BOTTOM,
              backgroundColor: AppColors.lilacColor, colorText: AppColors.white);
          // Update bookedSessions by removing the canceled session
          if (bookedSessions?.data?.upcomingSessionDetails != null) {
            bookedSessions!.data!.upcomingSessionDetails =
                bookedSessions!.data!.upcomingSessionDetails!
                    .where((session) => session.bookingId.toString() != bookingId)
                    .toList();
          }
          notifyListeners();
        } else {
          errorMessage = resModel.responseText ?? 'Failed to cancel booking';
          Get.snackbar('Error', errorMessage!, snackPosition: SnackPosition.BOTTOM,
              backgroundColor: AppColors.lilacColor, colorText: AppColors.white);
        }
      } else {
        errorMessage = 'Failed to cancel booking. Status: ${response.statusCode}';
        Get.snackbar('Error', errorMessage!, snackPosition: SnackPosition.BOTTOM,
            backgroundColor: AppColors.lilacColor, colorText: AppColors.white);
      }
    } on dio.DioException catch (err) {
      log("Cancel error: ${err.message}");
      errorMessage = _handleDioError(err);
      Get.snackbar('Error', errorMessage!, snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.lilacColor, colorText: AppColors.white);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  String _handleDioError(dio.DioException error) {
    String msg = 'An error occurred. Please try again.';
    if (error.response != null) {
      final data = error.response!.data;
      if (data is Map && data.containsKey('message')) {
        msg = data['message'].toString();
      } else {
        msg = 'A session cannot be canceled more than once.';
      }
    } else if (error.type == dio.DioExceptionType.connectionTimeout ||
        error.type == dio.DioExceptionType.receiveTimeout) {
      msg = 'Connection timed out. Please check your internet.';
    } else if (error.type == dio.DioExceptionType.connectionError) {
      msg = 'No internet connection. Please try again.';
    }
    return msg;
  }

  void clearMessages() {
    successMessage = null;
    errorMessage = null;
    notifyListeners();
  }

  void clear() {
    sessionModel = null;
    bookedSessions = null;
    errorMessage = null;
    successMessage = null;
    isLoading = false;
    selectedCategoryName = 'All Sessions';
    notifyListeners();
  }
}
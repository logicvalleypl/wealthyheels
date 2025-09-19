


import 'dart:developer';
import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wealthy_heels/views/history/history.dart';
import '../../../model/session_model.dart';
import '../../../utils/app_url.dart';
import '../Repo/repo.dart';

class HistoryProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  SessionModel? sessionModel;
  SessionModel? bookedSessions;
  bool isLoading = false;
  String? errorMessage;
  String? successMessage;

  Future<void> fetchSessions({
    required BuildContext context,
    required String startDate,
    required String endDate,
  }) async {
    final start = DateTime.parse(startDate);
    final end = DateTime.parse(endDate);
    final oneDayDiff = end.difference(start).inDays == 1;
    final sameDay = startDate == endDate;

    if (!sameDay && !oneDayDiff) {
      sessionModel = null;
      errorMessage = 'Sessions can only be viewed for a single date or a one-day range.';
      isLoading = false;
      notifyListeners();
      Get.snackbar(
        'Error',
        errorMessage!,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    isLoading = true;
    errorMessage = null;
    sessionModel = null;
    notifyListeners();

    try {
      final dio.Response response = await _apiService.getSessionMethod(
        startDate: startDate,
        endDate: endDate,
      );
      if (response.statusCode == 200) {
        sessionModel = SessionModel.fromJson(response.data);
        if (sessionModel?.responseCode != 201) {
          errorMessage = sessionModel?.responseText ?? 'Failed to load sessions';
          Get.snackbar(
            'Error',
            errorMessage!,
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
      } else {
        errorMessage = 'Failed to load sessions. Please try again.';
        Get.snackbar(
          'Error',
          errorMessage!,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } on dio.DioException catch (error) {
      log("Session fetch error: ${error.message}");
      errorMessage = _handleDioError(error);
      Get.snackbar(
        'Error',
        errorMessage!,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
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
    final oneDayDiff = end.difference(start).inDays == 1;
    final sameDay = startDate == endDate;

    if (!sameDay && !oneDayDiff) {
      errorMessage = 'Booking is only allowed for a single date or a one-day range.';
      notifyListeners();
      Get.snackbar(
        'Error',
        errorMessage!,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      for (var sessionId in sessionIds) {
        print('Booking session ID: $sessionId');
        final response = await _apiService.bookSessionMethod(sessionId: sessionId.toString());
        if (response.statusCode == 200) {
          final sessionModel = SessionModel.fromJson(response.data);
          if (sessionModel.responseCode == 201) {
            Get.to(() => HistoryScreen());
            Get.snackbar(
              'Success',
              'Booked session successfully',
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: Colors.green,
              colorText: Colors.white,
            );
          } else {
            errorMessage = sessionModel.responseText ?? 'Failed to book session';
            Get.snackbar(
              'Error',
              errorMessage!,
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: Colors.red,
              colorText: Colors.white,
            );
            return;
          }
        } else {
          throw dio.DioException(
            response: response,
            requestOptions: dio.RequestOptions(path: AppUrl.bookedSessions),
            error: 'Unexpected status code: ${response.statusCode}',
          );
        }
      }
      await fetchSessions(
        context: context,
        startDate: startDate,
        endDate: endDate,
      );
      await fetchBookedSessions();
    } on dio.DioException catch (error) {
      log("Booking error: ${error.message}");
      if (error.response?.statusCode == 404) {
        errorMessage = 'Waiting for approval';
      } else {
        errorMessage = _handleDioError(error);
      }
      Get.snackbar(
        'Error',
        errorMessage!,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchBookedSessions() async {
    isLoading = true;
    errorMessage = null;
    successMessage = null;
    notifyListeners();

    try {
      final response = await _apiService.getBookedSessions();
      if (response.statusCode == 200) {
        print("Status Code..... ${response.statusCode}");
        bookedSessions = SessionModel.fromJson(response.data);
      } else {
        errorMessage = response.statusMessage ?? 'Failed to fetch bookings';
        Get.snackbar(
          'Error',
          errorMessage!,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } on dio.DioException catch (error) {
      log("Booked sessions fetch error: ${error.message}");
      errorMessage = _handleDioError(error);
      Get.snackbar(
        'Error',
        errorMessage!,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> cancelBooking(String sessionId) async {
    try {
      final response = await _apiService.cancelBooking(bookingId: sessionId);
      if (response.statusCode == 200) {
        successMessage = 'Cancelled the session successfully';
        if (bookedSessions?.data?.upcomingSessionDetails != null) {
          bookedSessions!.data!.upcomingSessionDetails = bookedSessions!.data!.upcomingSessionDetails!
              .map((session) {
            if (session.bookingId.toString() == sessionId) {
              return UpcomingSessionDetail(
                date: session.date,
                startTime: session.startTime,
                sessionType: session.sessionType,
                status: 'Cancelled',
                sessionStatusId: session.sessionStatusId,
                bookingStatusId: session.bookingStatusId,
                isDeletable: session.isDeletable,
                isCancelable: 0,
                coach: session.coach,
                bookingId: session.bookingId,
                sessionId: session.sessionId,
                sessionPrice: session.sessionPrice,
                action: session.action,
                cancel: session.cancel,
              );
            }
            return session;
          }).toList();
        }
        notifyListeners();
      } else {
        errorMessage = response.statusMessage ?? 'Failed to cancel booking';
        Get.snackbar(
          'Error',
          errorMessage!,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } on dio.DioException catch (error) {
      log("Cancel booking error: ${error.message}");
      errorMessage = _handleDioError(error);
      Get.snackbar(
        'Error',
        errorMessage!,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      notifyListeners();
    }
  }

  String? _handleDioError(dio.DioException error) {
    String errorMessage = 'You cannot cancel a session more than once.';
    if (error.response != null) {
      final data = error.response!.data;
      if (data is Map && data.containsKey('message')) {
        errorMessage = data['message'].toString();
      }
    } else if (error.type == dio.DioExceptionType.connectionTimeout ||
        error.type == dio.DioExceptionType.receiveTimeout) {
      errorMessage = 'Connection timed out. Please check your internet connection.';
    } else if (error.type == dio.DioExceptionType.connectionError) {
      errorMessage = 'No internet connection. Please try again.';
    }
    return errorMessage;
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
    notifyListeners();
  }
}
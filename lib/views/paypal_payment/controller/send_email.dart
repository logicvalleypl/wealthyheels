// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
// import 'package:wealthy_heels/model/send_email_model.dart';
// import 'package:wealthy_heels/views/Repo/repo.dart';

// class EmailProvider with ChangeNotifier {
//   final ApiService apiService = ApiService();

//   bool _isLoading = false;
//   String? _errorMessage;
//   EmailResponse? _emailResponse;

//   bool get isLoading => _isLoading;
//   String? get errorMessage => _errorMessage;
//   EmailResponse? get emailResponse => _emailResponse;

//   /// 🔹 Send Email API Call
//   Future<void> sendEmail({required String id}) async {
//     _isLoading = true;
//     _errorMessage = null;
//     notifyListeners();

//     try {
//       final response = await apiService.SendEmail(id: id);

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         final data = EmailResponse.fromJson(response.data);
//         _emailResponse = data;
//       } else {
//         _errorMessage = "Something went wrong! (${response.statusCode})";
//       }
//     } on DioException catch (dioError) {
//       _errorMessage =
//           dioError.response?.data?['message'] ??
//           "Network error: ${dioError.message}";
//     } catch (e) {
//       _errorMessage = e.toString();
//     } finally {
//       _isLoading = false;
//       notifyListeners();
//     }
//   }
// }

import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:wealthy_heels/model/send_email_model.dart';
import 'package:wealthy_heels/views/Repo/repo.dart';

class EmailProvider with ChangeNotifier {
  final ApiService apiService = ApiService();

  bool _isLoading = false;
  String? _errorMessage;
  EmailResponse? _emailResponse;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  EmailResponse? get emailResponse => _emailResponse;

  /// 🔹 Send Email API Call
  Future<void> sendEmail({
    required String id,
    required String type, // ✅ Added
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await apiService.SendEmail(
        id: id,
        type: type,
      ); // ✅ Pass both

      if (response.statusCode == 200 || response.statusCode == 201) {
        _emailResponse = EmailResponse.fromJson(response.data);
      } else {
        _errorMessage = "Something went wrong! (${response.statusCode})";
      }
    } on DioException catch (dioError) {
      _errorMessage =
          dioError.response?.data?['message'] ??
          "Network error: ${dioError.message}";
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}

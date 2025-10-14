import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:wealthy_heels/model/templates_model.dart';
import 'package:wealthy_heels/views/Repo/repo.dart';

class BookProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  BookResponse? _bookResponse;
  BookResponse? get bookResponse => _bookResponse;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  /// ✅ Fetch Book Templates
  Future<void> fetchBookTemplates({FormData? params}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _apiService.getBooktemplates(params: params);

      if (response.statusCode == 200) {
        final data = response.data;

        // Check if response contains proper structure
        if (data != null && data is Map<String, dynamic>) {
          _bookResponse = BookResponse.fromJson(data);
        } else {
          _errorMessage = "Invalid response format";
        }
      } else {
        _errorMessage = "Failed with status: ${response.statusCode}";
      }
    } catch (e) {
      _errorMessage = e.toString();
      debugPrint("❌ BookProvider Error: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}

// about_provider.dart
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../../../model/about_model.dart';
import '../../Repo/repo.dart';

class AboutProvider with ChangeNotifier {
  AboutModel? _aboutData;
  bool _isLoading = false;
  String? _errorMessage;

  AboutModel? get aboutData => _aboutData;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  final _apiService = ApiService();

  Future<void> fetchAboutUsData() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _apiService.getAboutUsData();
      if (response.statusCode == 200) {
        _aboutData = AboutModel.fromJson(response.data);
      } else {
        _errorMessage = 'Failed to load data: ${response.statusMessage}';
      }
    } on DioException catch (e) {
      _errorMessage = 'Dio error: ${e.message}';
    } catch (e) {
      _errorMessage = 'Unexpected error: $e';
    }

    _isLoading = false;
    notifyListeners();
  }
}

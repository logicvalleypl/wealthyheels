


import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:wealthy_heels/views/Repo/repo.dart';
import 'dart:convert';

import '../../../model/profile_model.dart';

class ProfileProvider extends ChangeNotifier {
  PersonalProfile? _personalProfile;
  bool _isLoading = false;
  String? _errorMessage;

  PersonalProfile? get personalProfile => _personalProfile;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  ApiService apiService = ApiService();

  Future<void> fetchProfileData({FormData? params}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await apiService.getProfileData();
      if (response.statusCode == 200 || response.statusCode == 201) {
        final profileModel = ProfileModel.fromJson(response.data);
        _personalProfile = profileModel.data?.personalProfile;
      } else {
        _errorMessage = 'Failed to load profile: ${response.statusCode}';
      }
    } catch (e) {
      _errorMessage = 'Error fetching profile: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
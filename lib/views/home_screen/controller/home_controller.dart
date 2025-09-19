import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/multipart/form_data.dart' as dio;
import '../../../model/home_model.dart';
import '../../Repo/repo.dart';

class HomeProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  HomeModel? _homeData;
  bool _isLoading = false;
  String? _errorMessage;
  HomeModel? get homeData => _homeData;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  Future<void> fetchHomeData() async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();
      final response = await _apiService.getHomeData();
      if(response.statusCode == 200 || response.statusCode == 201) {
        _homeData = HomeModel.fromJson(response.data);
        _isLoading = false;
        notifyListeners();
      }
      else{
        Text("No Data");
      }}
    catch (e, s) {
      print("ErrorInHome: ${e}");
      print("StraceInHome: ${s}");

      _isLoading = false;
      _errorMessage = e.toString();
      notifyListeners();
      Get.snackbar('Error', 'Failed to fetch home data: $e');
    }
  }
}
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../../model/consultant_model.dart';
import '../../Repo/repo.dart';

class ConsultantProvider with ChangeNotifier {
  ConsultantModel? _consultantData;
  bool _isLoading = false;
  String? _errorMessage;

  ConsultantModel? get consultantDatass => _consultantData;

  bool get isLoading => _isLoading;

  String? get errorMessage => _errorMessage;

  final ApiService _apiService = ApiService();

  Future<void> fetchConsultantData({required int page, required int limit}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _apiService.getConsultantData(
        params: FormData.fromMap({
          'page': page.toString(),
          'limit': limit.toString(),
        }),
      );
      if (response.statusCode == 200) {
        _consultantData = ConsultantModel.fromJson(response.data);
        _isLoading = false;
        notifyListeners();
      } else {
        _isLoading = false;
        _errorMessage = 'Failed to load data: ${response.statusMessage}';
        notifyListeners();
      }
    } on DioException catch (e) {
      _isLoading = false;
      _errorMessage = 'Error fetching data: ${e.message}';
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Unexpected error: $e';
      notifyListeners();
    }
  }

}
// import 'package:dio/dio.dart' as dio;
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../../model/category_model.dart';
// import '../../../model/community_model.dart';
// import '../../Repo/repo.dart';

// class CommunityProvider extends ChangeNotifier {
//   CommunityModel? _communityListing;
//   List<Category> categories = [];
//   final ApiService _apiService = ApiService();
//   int? selectedCategoryId = 0; // Default to Networking (id: 0)
//   bool isLoading = false;
//   String? errorMessage;

//   CommunityModel? get communityListing => _communityListing;

//   // Set loading state
//   void setLoading(bool load) {
//     isLoading = load;
//     notifyListeners();
//   }

//   // Fetch Community Data
//   Future<void> fetchCommunityData({int page = 10}) async {
//     var data = dio.FormData.fromMap({
//       'page': page.toString(),
//       'limit': '',
//       'category':
//           selectedCategoryId?.toString() ??
//           '0', // Use selected category, default to 0
//     });

//     try {
//       setLoading(true);
//       errorMessage = null;

//       print('Fetching communities with params: ${data.fields}');

//       final response = await _apiService.getCommunityData(params: data);

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         _communityListing = CommunityModel.fromJson(response.data);
//         print(
//           'Fetched ${_communityListing?.data?.communities?.length} communities',
//         );
//       } else {
//         errorMessage = 'Server error: ${response.statusCode}';
//         Get.snackbar(
//           'Error',
//           'Failed to fetch community data: ${response.statusCode}',
//           snackPosition: SnackPosition.BOTTOM,
//         );
//       }
//     } catch (e, s) {
//       errorMessage = 'Failed to fetch community data: $e';
//       Get.snackbar('Error', errorMessage!, snackPosition: SnackPosition.BOTTOM);
//       print('Error: $e');
//       print('Stacktrace: $s');
//     } finally {
//       setLoading(false);
//       notifyListeners();
//     }
//   }
// }

import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../model/category_model.dart';
import '../../../model/community_model.dart';
import '../../Repo/repo.dart';

class CommunityProvider extends ChangeNotifier {
  CommunityModel? _communityListing;
  List<Category> categories = [];
  final ApiService _apiService = ApiService();
  int? selectedCategoryId = 0; // Default to Networking (id: 0)
  bool isLoading = false;
  String? errorMessage;

  CommunityModel? get communityListing => _communityListing;

  // Set loading state
  void setLoading(bool load) {
    isLoading = load;
    notifyListeners();
  }

  // Fetch Community Data
  Future<void> fetchCommunityData({int page = 1, int limit = 10}) async {
    var data = dio.FormData.fromMap({
      'page': page.toString(),
      'limit': limit.toString(), // Set limit to 10
      'category':
          selectedCategoryId?.toString() ?? '0', // Use selected category
    });

    try {
      setLoading(true);
      errorMessage = null;

      print('Fetching communities with params: ${data.fields}');

      final response = await _apiService.getCommunityData(params: data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        _communityListing = CommunityModel.fromJson(response.data);
        print(
          'Fetched ${_communityListing?.data?.communities?.length} communities',
        );
      } else {
        errorMessage = 'Server error: ${response.statusCode}';
        Get.snackbar(
          'Error',
          'Failed to fetch community data: ${response.statusCode}',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e, s) {
      errorMessage = 'Failed to fetch community data: $e';
      Get.snackbar('Error', errorMessage!, snackPosition: SnackPosition.BOTTOM);
      print('Error: $e');
      print('Stacktrace: $s');
    } finally {
      setLoading(false);
      notifyListeners();
    }
  }
}

// import 'package:dio/dio.dart' as dio;
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:wealthy_heels/utils/app_constant.dart';
// import '../../../model/category_model.dart';
// import '../../../model/course_model.dart';
// import '../../Repo/repo.dart';
//
// class CourseProvider extends ChangeNotifier {
//   CourseListingModel? courseListing; // Renamed to follow naming conventions
//   List<Category> categories = []; // Specify type for clarity
//   final ApiService _apiService = ApiService();
//   int? selectedCategoryId;
//   bool isLoading = false;
//   String? errorMessage;
//
//   void setLoading(bool load) {
//     isLoading = load;
//     notifyListeners();
//   }
//
//   Future<void> fetchCourses({int page = 1, int limit = 10}) async {
//     var data = dio.FormData.fromMap({
//       'page': page.toString(),
//       'limit': limit.toString(),
//       'category': selectedCategoryId?.toString() ?? '0', // Send 0 for All Categories
//     });
//
//     print('token here....: ${AppConstant.getUserToken}');
//     print('Fetching courses with category: ${data.fields}');
//
//     try {
//       setLoading(true);
//
//       final response = await _apiService.getCoursesData(params: data);
//       if (response.statusCode == 200) {
//         courseListing = CourseListingModel.fromJson(response.data);
//       } else {
//         errorMessage = 'Failed to load courses: ${response.statusMessage}';
//       }
//
//       setLoading(false);
//       errorMessage = null;
//     } catch (e, s) {
//       setLoading(false);
//       errorMessage = 'Failed to fetch courses: $e';
//       notifyListeners();
//       Get.snackbar('Error', errorMessage!);
//       print('Error: $e');
//       debugPrint('Stacktrace: $s');
//     }
//     notifyListeners();
//   }
//
//   Future<void> fetchCourseCategories() async {
//     try {
//       setLoading(true);
//       final response = await _apiService.getCourseCategoryData();
//       if (response.statusCode == 200) {
//         final categoryModel = ProductCategoryModel.fromJson(response.data);
//         categories = categoryModel.data?.categories ?? [];
//         errorMessage = null;
//       } else {
//         errorMessage = 'Failed to load categories: ${response.statusMessage}';
//       }
//     } catch (e) {
//       errorMessage = 'Failed to load categories: $e';
//     } finally {
//       setLoading(false);
//       notifyListeners();
//     }
//   }
//
//   void setSelectedCategory(int? categoryId, String categoryName) {
//     selectedCategoryId = categoryId;
//     notifyListeners();
//     fetchCourses(); // Fetch courses immediately after category change
//   }
//
//   String get currentCategoryName {
//     if (selectedCategoryId == null) return 'All Categories';
//     return categories.firstWhere(
//           (cat) => cat.id == selectedCategoryId,
//       orElse: () => Category(name: 'All Categories'),
//     ).name ?? 'All Categories';
//   }
// }

import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wealthy_heels/utils/app_constant.dart';
import '../../../model/category_model.dart';
import '../../../model/course_model.dart';
import '../../Repo/repo.dart';

class CourseProvider extends ChangeNotifier {
  CourseListingModel? courseListing; // Renamed to follow naming conventions
  List<Category> categories = []; // Specify type for clarity
  final ApiService _apiService = ApiService();
  int? selectedCategoryId;
  bool isLoading = false;
  String? errorMessage;

  void setLoading(bool load) {
    isLoading = load;
    notifyListeners();
  }

  Future<void> fetchCourses({int page = 1, int limit = 100}) async {
    var data = dio.FormData.fromMap({
      'page': page.toString(),
      'limit': limit.toString(),
      'category':
          selectedCategoryId?.toString() ?? '0', // Send 0 for All Categories
    });

    print('token here....: ${AppConstant.getUserToken}');
    print('Fetching courses with category: ${data.fields}');

    try {
      setLoading(true);

      final response = await _apiService.getCoursesData(params: data);
      if (response.statusCode == 200) {
        courseListing = CourseListingModel.fromJson(response.data);
      } else {
        errorMessage = 'Failed to load courses: ${response.statusMessage}';
      }

      setLoading(false);
      errorMessage = null;
    } catch (e, s) {
      setLoading(false);
      errorMessage = 'Failed to fetch courses: $e';
      notifyListeners();
      Get.snackbar('Error', errorMessage!);
      print('Error: $e');
      debugPrint('Stacktrace: $s');
    }
    notifyListeners();
  }

  Future<void> fetchCourseCategories() async {
    try {
      setLoading(true);
      final response = await _apiService.getCourseCategoryData();
      if (response.statusCode == 200) {
        final categoryModel = ProductCategoryModel.fromJson(response.data);
        // Add "All Categories" as the first option
        categories = [
          Category(
            id: null,
            name: 'All Categories',
          ), // Null ID for All Categories
          ...?categoryModel.data?.categories,
        ];
        errorMessage = null;
      } else {
        errorMessage = 'Failed to load categories: ${response.statusMessage}';
      }
    } catch (e) {
      errorMessage = 'Failed to load categories: $e';
    } finally {
      setLoading(false);
      notifyListeners();
    }
  }

  void setSelectedCategory(int? categoryId, String categoryName) {
    selectedCategoryId = categoryId;
    notifyListeners();
    fetchCourses(); // Fetch courses immediately after category change
  }

  String get currentCategoryName {
    if (selectedCategoryId == null) return 'All Categories';
    return categories
            .firstWhere(
              (cat) => cat.id == selectedCategoryId,
              orElse: () => Category(id: null, name: 'All Categories'),
            )
            .name ??
        'All Categories';
  }
}

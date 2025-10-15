// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
// import 'package:wealthy_heels/model/templates_model.dart';
// import 'package:wealthy_heels/views/Repo/repo.dart';

// class BookTemplateProvider with ChangeNotifier {
//   final ApiService _apiService = ApiService();

//   bool _isLoading = false;
//   String? _errorMessage;
//   BookTemplateResponse? _bookTemplateResponse;

//   bool get isLoading => _isLoading;
//   String? get errorMessage => _errorMessage;
//   List<Book> get books => _bookTemplateResponse?.data?.books ?? [];

//   /// optional pagination info
//   int currentPage = 1;
//   int limit = 10;

//   Future<void> fetchBookTemplates({int page = 1, int limit = 10}) async {
//     try {
//       _setLoading(true);

//       // ✅ Prepare request parameters using FormData
//       final formData = FormData.fromMap({
//         'page': page.toString(),
//         'limit': limit.toString(),
//       });

//       print('🔹 Fetching book templates with params: ${formData.fields}');

//       // ✅ Send request
//       final response = await _apiService.getBooktemplates(params: formData);

//       print('🔹 API Response Code: ${response.statusCode}');

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         _bookTemplateResponse = BookTemplateResponse.fromJson(response.data);
//         _errorMessage = null;
//         print(
//           '✅ Book templates fetched: ${_bookTemplateResponse?.data?.books?.length ?? 0} items',
//         );
//       } else {
//         _errorMessage =
//             'Failed to load templates: ${response.statusMessage ?? 'Unknown error'}';
//         print('❌ Error fetching templates: ${response.statusMessage}');
//       }
//     } catch (e, s) {
//       _errorMessage = 'Failed to load templates: $e';
//       print('❌ Exception: $e');
//       print('Stacktrace: $s');
//     } finally {
//       _setLoading(false);
//     }
//   }

//   /// Private helper for state updates
//   void _setLoading(bool value) {
//     _isLoading = value;
//     notifyListeners();
//   }
// }
import 'package:flutter/foundation.dart'
    hide Category; // 👈 hide Flutter's Category
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:wealthy_heels/model/gettemplates_category.dart'; // your model Category
import 'package:wealthy_heels/model/templates_model.dart';
import 'package:wealthy_heels/views/Repo/repo.dart';

class BookTemplateProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  // 🔹 Book templates state
  bool _isLoading = false;
  String? _errorMessage;
  BookTemplateResponse? _bookTemplateResponse;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<Book> get books => _bookTemplateResponse?.data?.books ?? [];

  // 🔹 Pagination
  int currentPage = 1;
  int limit = 100;

  // 🔹 Category state
  List<Category> categories = [];
  int? selectedCategoryId;
  String? selectedCategoryName;

  /// =======================
  /// BOOK TEMPLATES FETCHING
  /// =======================
  Future<void> fetchBookTemplates({int page = 1, int limit = 10}) async {
    try {
      _setLoading(true);

      final formData = FormData.fromMap({
        'page': page.toString(),
        'limit': limit.toString(),
        if (selectedCategoryId != null)
          'category': selectedCategoryId.toString(),
      });

      if (kDebugMode) {
        print('🔹 Fetching book templates with params: ${formData.fields}');
      }

      final response = await _apiService.getBooktemplates(params: formData);

      if (kDebugMode) {
        print('🔹 API Response Code: ${response.statusCode}');
      }

      if (response.statusCode == 200 || response.statusCode == 201) {
        _bookTemplateResponse = BookTemplateResponse.fromJson(response.data);
        _errorMessage = null;

        if (kDebugMode) {
          print(
            '✅ Book templates fetched: ${_bookTemplateResponse?.data?.books?.length ?? 0} items',
          );
        }
      } else {
        _errorMessage =
            'Failed to load templates: ${response.statusMessage ?? 'Unknown error'}';
        if (kDebugMode) {
          print('❌ Error fetching templates: ${response.statusMessage}');
        }
      }
    } catch (e, s) {
      _errorMessage = 'Failed to load templates: $e';
      if (kDebugMode) {
        print('❌ Exception: $e');
        print('Stacktrace: $s');
      }
    } finally {
      _setLoading(false);
    }
  }

  /// =========================
  /// CATEGORY FETCHING SECTION
  /// =========================
  Future<void> fetchTemplatesCategories() async {
    try {
      _setLoading(true);

      final response = await _apiService.getTemplateCategoryData();

      if (response.statusCode == 200 || response.statusCode == 201) {
        final categoryModel = CategoryResponse.fromJson(response.data);

        categories = [
          Category(id: null, name: 'All Categories'),
          ...?categoryModel.data?.categories,
        ];

        selectedCategoryId = null;
        selectedCategoryName = 'All Categories';
        _errorMessage = null;

        if (kDebugMode) {
          print('✅ Categories fetched: ${categories.length}');
        }
      } else {
        _errorMessage = 'Failed to load categories: ${response.statusMessage}';
        if (kDebugMode) {
          print('❌ Error: ${response.statusMessage}');
        }
      }
    } catch (e) {
      _errorMessage = 'Failed to load categories: $e';
      if (kDebugMode) {
        print('⚠️ Exception: $e');
      }
    } finally {
      _setLoading(false);
    }
  }

  /// 🔹 Set selected category
  void setSelectedCategory(int? categoryId, String categoryName) {
    selectedCategoryId = categoryId;
    selectedCategoryName = categoryName;

    if (kDebugMode) {
      print('📘 Selected category: ID=$categoryId, Name=$categoryName');
    }

    notifyListeners();
    // Automatically fetch templates for selected category
    fetchBookTemplates(page: 1, limit: limit);
  }

  /// 🔹 Current category name getter
  String get currentCategoryName => selectedCategoryName ?? 'All Categories';

  /// Private helper for loading state
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}

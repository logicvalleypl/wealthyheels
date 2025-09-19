// import 'package:dio/dio.dart' as dio;
// import 'package:flutter/material.dart';
// import 'package:wealthy_heels/model/book_model.dart';
// import 'package:wealthy_heels/model/category_model.dart';
// import 'package:wealthy_heels/views/Api_Services/api_services.dart';
//
// import '../../Repo/repo.dart';
//
// class BookDetailProvider with ChangeNotifier {
//   BookListingModel? bookListing;
//   List<Category> categories = [];
//   ApiService apiService = ApiService();
//   int? selectedCategoryId = 0; // Default to Children (id: 0)
//   bool isLoading = false;
//   String? errorMessage;
//
//   void setLoading(bool load) {
//     isLoading = load;
//     notifyListeners();
//   }
//
//   // Fetch book details
//   Future<void> fetchBookDetails({int page = 1, required int limit}) async {
//     try {
//       setLoading(true);
//       var data = dio.FormData.fromMap({
//         'page': page.toString(),
//         'limit': limit.toString(),
//         'category': selectedCategoryId?.toString() ?? '0', // Default to 0 for Children
//       });
//
//       print('Fetching books with params: ${data.fields}');
//
//       final response = await apiService.getBooksData(params: data);
//       if (response.statusCode == 200) {
//         bookListing = BookListingModel.fromJson(response.data);
//         print('Book listing fetched: ${bookListing?.data?.books?.length} books');
//       } else {
//         errorMessage = 'Failed to load books: ${response.statusMessage}';
//       }
//
//       errorMessage = null;
//     } catch (e, s) {
//       print('Error fetching books: $e');
//       print('Stacktrace: $s');
//       errorMessage = 'Failed to load books: $e';
//     } finally {
//       setLoading(false);
//       notifyListeners();
//     }
//   }
//
//   // Fetch categories
//   Future<void> fetchBookCategories() async {
//     try {
//       setLoading(true);
//       final response = await apiService.getBookCategoryData();
//       if (response.statusCode == 200) {
//         final categoryModel = ProductCategoryModel.fromJson(response.data);
//         categories = categoryModel.data?.categories ?? [];
//         // Ensure Children (id: 0) is selected by default if available
//         if (categories.any((cat) => cat.id == 0)) {
//           selectedCategoryId = 0;
//         } else if (categories.isNotEmpty) {
//           selectedCategoryId = categories.first.id;
//         }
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
//   // Set selected category
//   void setSelectedCategory(int? categoryId, String categoryName) {
//     selectedCategoryId = categoryId ?? 0; // Default to 0 if null
//     notifyListeners();
//     fetchBookDetails(limit: 100); // Fetch books immediately after category change
//   }
//
//   // Get current category name
//   String get currentCategoryName {
//     if (selectedCategoryId == null || selectedCategoryId == 0) {
//       return categories.firstWhere(
//             (cat) => cat.id == 0,
//         orElse: () => Category(name: 'All Categories'),
//       ).name ?? 'All Categories';
//     }
//     return categories.firstWhere(
//           (cat) => cat.id == selectedCategoryId,
//       orElse: () => Category(name: 'Unknown'),
//     ).name ?? 'Unknown';
//   }
// }

import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:wealthy_heels/model/book_model.dart';
import 'package:wealthy_heels/model/category_model.dart';
import 'package:wealthy_heels/views/Api_Services/api_services.dart';

import '../../Repo/repo.dart';

class BookDetailProvider with ChangeNotifier {
  BookListingModel? bookListing;
  List<Category> categories = [];
  ApiService apiService = ApiService();
  int? selectedCategoryId; // Allow null for "All Categories"
  String? selectedCategoryName; // Store the selected category name
  bool isLoading = false;
  String? errorMessage;

  void setLoading(bool load) {
    isLoading = load;
    notifyListeners();
  }

  // Fetch book details
  Future<void> fetchBookDetails({int page = 1, required int limit}) async {
    try {
      setLoading(true);
      var data = dio.FormData.fromMap({
        'page': page.toString(),
        'limit': limit.toString(),
        if (selectedCategoryId != null) 'category': selectedCategoryId.toString(),
      });

      print('Fetching books with params: ${data.fields}');

      final response = await apiService.getBooksData(params: data);
      if (response.statusCode == 200) {
        bookListing = BookListingModel.fromJson(response.data);
        print('Book listing fetched: ${bookListing?.data?.books?.length} books');
      } else {
        errorMessage = 'Failed to load books: ${response.statusMessage}';
        print('Error: ${response.statusMessage}');
      }

      errorMessage = null;
    } catch (e, s) {
      print('Error fetching books: $e');
      print('Stacktrace: $s');
      errorMessage = 'Failed to load books: $e';
    } finally {
      setLoading(false);
      notifyListeners();
    }
  }

  // Fetch categories
  Future<void> fetchBookCategories() async {
    try {
      setLoading(true);
      final response = await apiService.getBookCategoryData();
      if (response.statusCode == 200) {
        final categoryModel = ProductCategoryModel.fromJson(response.data);
        categories = [
          Category(id: null, name: 'All Categories'), // Add "All Categories" explicitly
          ...?categoryModel.data?.categories,
        ];
        // Set default to "All Categories" (null ID)
        selectedCategoryId = null;
        selectedCategoryName = 'All Categories';
        errorMessage = null;
        print('Categories fetched: ${categories.length}');
      } else {
        errorMessage = 'Failed to load categories: ${response.statusMessage}';
        print('Error: ${response.statusMessage}');
      }
    } catch (e) {
      print('Error fetching categories: $e');
      errorMessage = 'Failed to load categories: $e';
    } finally {
      setLoading(false);
      notifyListeners();
    }
  }

  // Set selected category
  void setSelectedCategory(int? categoryId, String categoryName) {
    selectedCategoryId = categoryId;
    selectedCategoryName = categoryName;
    print('Selected category: ID=$categoryId, Name=$categoryName');
    notifyListeners();
    fetchBookDetails(limit: 10); // Fetch books immediately after category change
  }

  // Get current category name
  String get currentCategoryName {
    return selectedCategoryName ?? 'All Categories';
  }
}
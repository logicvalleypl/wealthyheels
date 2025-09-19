// import 'package:dio/dio.dart' as dio;
// import 'package:flutter/material.dart';
// import 'package:wealthy_heels/model/category_model.dart';
// import 'package:wealthy_heels/model/shop_listing_model.dart';
// import 'package:wealthy_heels/views/Api_Services/api_services.dart';
//
// import '../../Repo/repo.dart';
//
// class ShopProvider with ChangeNotifier {
//   ShopListingModel? shopListing;
//   List<Category> categories = [];
//   ApiService apiService = ApiService();
//   int? selectedCategoryId; // Allow null for "All Categories"
//   String? selectedCategoryName;
//   bool isLoading = false;
//   String? errorMessage;
//
//   void setLoading(bool load) {
//     isLoading = load;
//     notifyListeners();
//   }
//
//   // Fetch shop details
//   Future<void> fetchShopDetails({int page = 1, required int limit}) async {
//     try {
//       setLoading(true);
//       var data = dio.FormData.fromMap({
//         'page': page.toString(),
//         'limit': limit.toString(),
//         if (selectedCategoryId != null) 'category': selectedCategoryId.toString(),
//       });
//
//       print('Fetching shops with params: ${data.fields}');
//
//       final response = await apiService.getShopData(params: data);
//       if (response.statusCode == 200) {
//         shopListing = ShopListingModel.fromJson(response.data);
//         print('Shop listing fetched: ${shopListing?.data?.shops?.length} shops');
//       } else {
//         errorMessage = 'Failed to load shops: ${response.statusMessage}';
//       }
//
//       errorMessage = null;
//     } catch (e, s) {
//       print('Error fetching shops: $e');
//       print('Stacktrace: $s');
//       errorMessage = 'Failed to load shops: $e';
//     } finally {
//       setLoading(false);
//       notifyListeners();
//     }
//   }
//
//   // Fetch shop categories
//   Future<void> fetchShopCategories() async {
//     try {
//       setLoading(true);
//       final response = await apiService.getShopCategoryData();
//       if (response.statusCode == 200) {
//         final categoryModel = ProductCategoryModel.fromJson(response.data);
//         categories = categoryModel.data?.categories ?? [];
//         // Set default to "All Categories" (null ID)
//         selectedCategoryId = null;
//         selectedCategoryName = 'All Categories';
//         errorMessage = null;
//       } else {
//         errorMessage = 'Failed to load categories: ${response.statusMessage}';
//       }
//     } catch (e) {
//       print('Error fetching categories: $e');
//       errorMessage = 'Failed to load categories: $e';
//     } finally {
//       setLoading(false);
//       notifyListeners();
//     }
//   }
//
//   // Set selected category
//   void setSelectedCategory(int? categoryId, String categoryName) {
//     selectedCategoryId = categoryId;
//     selectedCategoryName = categoryName;
//     notifyListeners();
//     fetchShopDetails(limit: 10); // Fetch shops immediately after category change
//   }
//
//   // Get current category name
//   String get currentCategoryName {
//     return selectedCategoryName ?? 'All Categories';
//   }
// }


import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:wealthy_heels/model/category_model.dart';
import 'package:wealthy_heels/model/shop_listing_model.dart';
import 'package:wealthy_heels/views/Api_Services/api_services.dart';

import '../../Repo/repo.dart';

class ShopProvider with ChangeNotifier {
  ShopListingModel? shopListing;
  List<Category> categories = [];
  ApiService apiService = ApiService();
  int? selectedCategoryId; // Allow null for "All Categories"
  String? selectedCategoryName;
  bool isLoading = false;
  String? errorMessage;

  void setLoading(bool load) {
    isLoading = load;
    notifyListeners();
  }

  // Fetch shop details
  Future<void> fetchShopDetails({int page = 1, required int limit}) async {
    try {
      setLoading(true);
      var data = dio.FormData.fromMap({
        'page': page.toString(),
        'limit': limit.toString(),
        if (selectedCategoryId != null) 'category': selectedCategoryId.toString(),
      });

      print('Fetching shops with params: ${data.fields}');

      final response = await apiService.getShopData(params: data);
      if (response.statusCode == 200) {
        shopListing = ShopListingModel.fromJson(response.data);
        print('Shop listing fetched: ${shopListing?.data?.shops?.length} shops');
      } else {
        errorMessage = 'Failed to load shops: ${response.statusMessage}';
      }

      errorMessage = null;
    } catch (e, s) {
      print('Error fetching shops: $e');
      print('Stacktrace: $s');
      errorMessage = 'Failed to load shops: $e';
    } finally {
      setLoading(false);
      notifyListeners();
    }
  }

  // Fetch shop categories
  Future<void> fetchShopCategories() async {
    try {
      setLoading(true);
      final response = await apiService.getShopCategoryData();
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
      } else {
        errorMessage = 'Failed to load categories: ${response.statusMessage}';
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
    notifyListeners();
    fetchShopDetails(limit: 10); // Fetch shops immediately after category change
  }

  // Get current category name
  String get currentCategoryName {
    return selectedCategoryName ?? 'All Categories';
  }
}
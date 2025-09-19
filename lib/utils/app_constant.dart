import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppConstant {
  static String saveUserToken = 'saveUserToken';
  static String saveUserRefresh = 'saveUserRefresh';
  static String saveUserID = 'saveUserID';
  static String saveUserEmail = 'saveUserEmail';
  static String saveUserPassword = 'saveUserPassword';
  static String userFcmToken = '';
  static String getUserToken = '';
  static String getUserRefresh = '';
  static String getUserID = '';
  static String getUserEmail = '';
  static String getUserPassword = '';

  ///variables

  static const String login = '';

  /// Clear user data from SharedPreferences
  static Future<void> clearUserToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(saveUserToken);
    await prefs.remove(saveUserRefresh);
    await prefs.remove(saveUserID);
    await prefs.remove(saveUserEmail);
    await prefs.remove(saveUserPassword);
  }

  static String validatePrice({
    double? price,
    required String currencyCode,
    required BuildContext context,
  }) {
    String priceSymbol = currencyCode.trim();

    print('currency code....: $currencyCode');

    if (price == null || price < 0) {
      switch (priceSymbol) {
        case '\$':
          return "0.0 $priceSymbol";
        case 'Fr':
          return "$priceSymbol 0.0";
        case '€':
          return "$priceSymbol 0.0";
        default:
          return "$priceSymbol 0.0";
      }
    } else {
      switch (priceSymbol) {
        case '\$':
          return "${price.toStringAsFixed(2)} $priceSymbol";
        case 'Fr':
          return "$priceSymbol ${price.toStringAsFixed(2)}";
        case '€':
          return "$priceSymbol ${price.toStringAsFixed(2)}";
        default:
          return "$priceSymbol ${price.toStringAsFixed(2)}";
      }
    }
  }
}

//
// import 'package:dio/dio.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:wealthy_heels/utils/app_constant.dart';
// import '../../utils/app_url.dart';
// import '../Api_Services/api_services.dart';
//
// class ApiService {
//   final APIClient apiClient = APIClient();
//
//   Future<Response> login({var params}) async {
//     try {
//       return await apiClient.post(
//         url: AppUrl.login,
//         params: params, // Expects FormData
//         baseUrl: 'https://wealthyheels.logic-valley.com/api',
//         headers: {'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR'},
//       );
//     } catch (e) {
//       rethrow;
//     }
//   }
//
//   Future<Response> changePasswordToNewPass({var params}) {
//     return apiClient.post(
//       url: AppUrl.changePassword,
//       params: params,
//       baseUrl: 'https://wealthyheels.logic-valley.com/api',
//       headers: {
//         'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
//         'token': AppConstant.getUserToken,
//       },
//     );
//   }
//
//   Future<Response> register({var params}) async {
//     try {
//       return await apiClient.post(
//         url: AppUrl.register,
//         params: params, // Expects FormData
//         baseUrl: 'https://wealthyheels.logic-valley.com/api',
//         headers: {'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR'},
//       );
//     } catch (e) {
//       rethrow;
//     }
//   }
//
//   Future<Response> forgotPassword({var params, url}) {
//     return apiClient.post(
//       url: url,
//
//       params: params,
//       headers: {'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR'},
//     );
//   }
//
//   Future<Response> verifyOtp({var params}) async {
//     try {
//       return await apiClient.post(
//         url: AppUrl.verifyOtp,
//         params: params, // Expects FormData
//         baseUrl: 'https://wealthyheels.logic-valley.com/api',
//         headers: {'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR'},
//       );
//     } catch (e) {
//       rethrow;
//     }
//   }
//
//   Future<Response> resendOtp({var params}) async {
//     try {
//       return await apiClient.post(
//         url: AppUrl.resendOtp,
//         params: params,
//         baseUrl: 'https://wealthyheels.logic-valley.com/api',
//         headers: {'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR'},
//       );
//     } catch (e) {
//       rethrow;
//     }
//   }
//
//   Future<Response> logout({var params}) {
//     return apiClient.post(url: AppUrl.logoutUrl, params: params);
//   }
//
//
//
//   Future<Response> getBooksData({FormData? params}) {
//     return apiClient.post(
//       url: AppUrl.bookListing,
//       params: params,
//       baseUrl: 'https://wealthyheels.logic-valley.com/api',
//       headers: {
//         'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
//         'token': AppConstant.getUserToken,
//
//       },
//     );
//   }
//
//   Future<Response> getBookCategoryData({FormData? params}) {
//     return apiClient.post(
//       url: AppUrl.bookCategory,
//       params: params,
//       baseUrl: 'https://wealthyheels.logic-valley.com/api',
//       headers: {
//         'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
//         'token': AppConstant.getUserToken,
//       },
//     );
//   }
//
//
//   Future<Response> getShopData({FormData? params}) {
//     return apiClient.post(
//       url: AppUrl.shopListing,
//       params: params,
//       baseUrl: 'https://wealthyheels.logic-valley.com/api',
//       headers: {
//         'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
//         'token': AppConstant.getUserToken,
//
//       },
//     );
//   }
//
//
//
//
//   Future<Response> getShopCategoryData({FormData? params}) {
//     return apiClient.post(
//       url: AppUrl.shopCategory,
//       params: params,
//       baseUrl: 'https://wealthyheels.logic-valley.com/api',
//       headers: {
//         'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
//         'token': AppConstant.getUserToken,
//       },
//     );
//   }
//
//
//
//   Future<Response> getCoursesData({FormData? params}) {
//     return apiClient.post(
//       url: AppUrl.courseListing,
//       params: params,
//       baseUrl: 'https://wealthyheels.logic-valley.com/api',
//       headers: {
//         'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
//         'token': AppConstant.getUserToken,
//       },
//     );
//   }
//
//
//
//   Future<Response> getCourseCategoryData({FormData? params}) {
//     return apiClient.post(
//       url: AppUrl.courseCategory,
//       params: params,
//       baseUrl: 'https://wealthyheels.logic-valley.com/api',
//       headers: {
//         'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
//         'token': AppConstant.getUserToken,
//       },
//     );
//   }
//
//   Future<Response> getHomeData({FormData? params}) {
//     return apiClient.post(
//       url: AppUrl.getHomeData,
//       params: params,
//       baseUrl: 'https://wealthyheels.logic-valley.com/api',
//
//       headers: {
//         'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
//         'token': AppConstant.getUserToken,
//       },
//     );
//   }
//
//   Future<Response> getCommunityData({FormData? params}) {
//     return apiClient.post(
//       url: AppUrl.communityListing,
//       params: params,
//       baseUrl: 'https://wealthyheels.logic-valley.com/api',
//       headers: {
//         'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
//         'token': AppConstant.getUserToken,
//       },
//     );
//   }
//
//   Future<Response> getCommunityCategoryData({FormData? params}) {
//     return apiClient.post(
//       url: AppUrl.communityCategory,
//       params: params,
//       baseUrl: 'https://wealthyheels.logic-valley.com/api',
//       headers: {
//         'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
//         'token': AppConstant.getUserToken,
//       },
//     );
//   }
//
//   Future<Response> getProfileData({FormData? params}) {
//     return apiClient.post(
//       url: AppUrl.profile,
//       //url: AppUrl.profile,
//       params: params,
//       baseUrl: 'https://wealthyheels.logic-valley.com/api',
//       headers: {
//         'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
//         'token': AppConstant.getUserToken,
//       },
//     );
//   }
//
//   Future<Response> getAboutUsData({FormData? params}) {
//     return apiClient.get(
//       url: AppUrl.aboutUs,
//       headers: {'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR'},
//     );
//   }
//
//
//   Future<Response> getSessionMethod({
//     required String endDate,
//     required String startDate,
//   }) {
//     final formData = FormData.fromMap({
//       'page_no': '1',
//       'limit': '50',
//       'start': startDate,
//       'end': endDate,
//     });
//
//     var headers = {
//       'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
//       'token': AppConstant.getUserToken,
//     };
//     return apiClient.post(
//       url: AppUrl.sessionListing,
//       params: formData,
//       headers: headers,
//       baseUrl: "https://wealthyheels.logic-valley.com/api",
//     );
//   }
//
//   Future<Response> bookSessionMethod({required String sessionId}) async {
//     var headers = {
//       'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
//       'token': AppConstant.getUserToken,
//     };
//
//     final formData = FormData.fromMap({'session_id': sessionId});
//
//     print('Booking session with ID: $sessionId');
//     print('Headers: $headers');
//     print('FormData: ${formData.fields}');
//     print('URL: https://wealthyheels.logic-valley.com/api${AppUrl.bookedSessions}');
//
//     try {
//       final response = await apiClient.post(
//         url: AppUrl.bookedSessions,
//         params: formData,
//         headers: headers,
//         baseUrl: "https://wealthyheels.logic-valley.com/api",
//       );
//       print('Response status: ${response.statusCode}');
//       print('Response data: ${response.data}');
//       return response;
//     } catch (e) {
//       print('Error in bookSessionMethod: $e');
//       rethrow;
//     }
//   }
//
//   // Added method for fetching booked sessions
//   Future<Response> getBookedSessions() {
//     var headers = {
//       'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
//       'token': AppConstant.getUserToken,
//
//     };
//
//     return apiClient.post(
//       url: AppUrl.getBookedSessions,
//       headers: headers,
//       baseUrl: "https://wealthyheels.logic-valley.com/api",
//       params: FormData.fromMap(
//           {
//             'listing': '',
//             'page_no': '',
//             'limit': '80'}),
//     );
//
//     //sessionListing
//   }
//
//
//
//   //Cancel session
//
//   Future<Response> cancelBooking({required String bookingId}) async {
//     SharedPreferences sp = await SharedPreferences.getInstance();
//
//     var headers = {
//       'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
//       'token': AppConstant.getUserToken,
//     };
//
//     final formData = FormData.fromMap({
//       'booking_id': bookingId,
//       'reason' : 'koye bhi reason'});
//
//     return apiClient.post(
//       url: AppUrl.cancelBookedSessions,
//       params: formData,
//       headers: headers,
//       baseUrl: "https://wealthyheels.logic-valley.com/api",
//     );
//   }
//
//   Future<Response> getConsultantData({FormData? params}) async {
//     try {
//       final response = await apiClient.post(
//         url: AppUrl.getConsultant,
//         params: params,
//         baseUrl: 'https://wealthyheels.logic-valley.com/api',
//         headers: {
//           'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
//           'token': AppConstant.getUserToken,
//         },
//       );
//       return response;
//     } catch (e) {
//       rethrow;
//     }
//   }
// }

import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wealthy_heels/utils/app_constant.dart';
import '../../utils/app_url.dart';
import '../Api_Services/api_services.dart';

class ApiService {
  final APIClient apiClient = APIClient();

  Future<Response> login({var params}) async {
    try {
      return await apiClient.post(
        url: AppUrl.login,
        params: params, // Expects FormData
        baseUrl: 'https://wealthyheels.com/admin/api',
        headers: {'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR'},
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> changePasswordToNewPass({var params}) {
    try {
      final fullUrl = '${AppUrl.baseUrl}${AppUrl.changePassword}';
      print("📡 Change Password URL: $fullUrl");
      print("📦 Params: $params");
      print(
        "📝 Headers: ${{'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR', 'token': AppConstant.getUserToken}}",
      );

      return apiClient.post(
        url: AppUrl.changePassword,
        params: params,
        baseUrl: AppUrl.baseUrl,
        headers: {
          'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
          'token': AppConstant.getUserToken,
        },
      );
    } catch (e) {
      rethrow;
    }
  }

  //   return apiClient.post(
  //     url: AppUrl.changePassword,
  //     params: params,
  //     baseUrl: 'https://wealthyheels.logic-valley.com/api',
  //     headers: {
  //       'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
  //       'token': AppConstant.getUserToken,
  //     },
  //   );
  // }

  Future<Response> register({var params}) async {
    try {
      return await apiClient.post(
        url: AppUrl.register,
        params: params, // Expects FormData
        baseUrl: AppUrl.baseUrl,
        headers: {'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR'},
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> forgotPassword({var params, url}) {
    return apiClient.post(
      url: url,
      params: params,
      headers: {'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR'},
    );
  }

  Future<Response> verifyOtp({var params}) async {
    try {
      return await apiClient.post(
        url: AppUrl.verifyOtp,
        params: params, // Expects FormData
        baseUrl: AppUrl.baseUrl,
        headers: {'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR'},
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> forgetverifyOtp({var params}) async {
    try {
      return await apiClient.post(
        url: AppUrl.verifyOtp,
        params: params, // Expects FormData
        baseUrl: AppUrl.baseUrl,
        headers: {'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR'},
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> resendOtp({var params}) async {
    try {
      return await apiClient.post(
        url: AppUrl.resendOtp,
        params: params,
        baseUrl: AppUrl.baseUrl,
        headers: {'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR'},
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> logout({var params}) {
    return apiClient.post(url: AppUrl.logoutUrl, params: params);
  }

  Future<Response> getBooksData({FormData? params}) {
    return apiClient.post(
      url: AppUrl.bookListing,
      params: params,
      baseUrl: AppUrl.baseUrl,
      headers: {
        'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
        'token': AppConstant.getUserToken,
      },
    );
  }

  Future<Response> getBookCategoryData({FormData? params}) {
    return apiClient.post(
      url: AppUrl.bookCategory,
      params: params,
      baseUrl: AppUrl.baseUrl,
      headers: {
        'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
        'token': AppConstant.getUserToken,
      },
    );
  }

  Future<Response> getShopData({FormData? params}) {
    return apiClient.post(
      url: AppUrl.shopListing,
      params: params,
      baseUrl: AppUrl.baseUrl,
      headers: {
        'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
        'token': AppConstant.getUserToken,
      },
    );
  }

  Future<Response> getShopCategoryData({FormData? params}) {
    return apiClient.post(
      url: AppUrl.shopCategory,
      params: params,
      baseUrl: AppUrl.baseUrl,
      headers: {
        'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
        'token': AppConstant.getUserToken,
      },
    );
  }

  Future<Response> getCoursesData({FormData? params}) {
    return apiClient.post(
      url: AppUrl.courseListing,
      params: params,
      baseUrl: AppUrl.baseUrl,
      headers: {
        'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
        'token': AppConstant.getUserToken,
      },
    );
  }

  Future<Response> getCourseCategoryData({FormData? params}) {
    return apiClient.post(
      url: AppUrl.courseCategory,
      params: params,
      baseUrl: AppUrl.baseUrl,
      headers: {
        'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
        'token': AppConstant.getUserToken,
      },
    );
  }

  Future<Response> getHomeData({FormData? params}) {
    return apiClient.post(
      url: AppUrl.getHomeData,
      params: params,
      baseUrl: AppUrl.baseUrl,
      headers: {
        'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
        'token': AppConstant.getUserToken,
      },
    );
  }

  Future<Response> getCommunityData({FormData? params}) {
    return apiClient.post(
      url: AppUrl.communityListing,
      params: params,
      baseUrl: AppUrl.baseUrl,
      headers: {
        'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
        'token': AppConstant.getUserToken,
      },
    );
  }

  Future<Response> getCommunityCategoryData({FormData? params}) {
    return apiClient.post(
      url: AppUrl.communityCategory,
      params: params,
      baseUrl: AppUrl.baseUrl,
      headers: {
        'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
        'token': AppConstant.getUserToken,
      },
    );
  }

  Future<Response> getProfileData({FormData? params}) {
    return apiClient.post(
      url: AppUrl.profile,
      params: params,
      baseUrl: AppUrl.baseUrl,
      headers: {
        'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
        'token': AppConstant.getUserToken,
      },
    );
  }

  Future<Response> getAboutUsData({FormData? params}) {
    return apiClient.get(
      url: AppUrl.aboutUs,
      headers: {'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR'},
    );
  }

  Future<Response> getSessionMethod({
    required String endDate,
    required String startDate,
  }) {
    final formData = FormData.fromMap({
      'page_no': '1',
      'limit': '50',
      'start': startDate,
      'end': endDate,
    });

    var headers = {
      'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
      'token': AppConstant.getUserToken,
    };
    return apiClient.post(
      url: AppUrl.sessionListing,
      params: formData,
      headers: headers,
      baseUrl: AppUrl.baseUrl,
    );
  }

  Future<Response> bookSessionMethod({required String sessionId}) async {
    var headers = {
      'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
      'token': AppConstant.getUserToken,
    };

    final formData = FormData.fromMap({'session_id': sessionId});

    print('Booking session with ID: $sessionId');
    print('Headers: $headers');
    print('FormData: ${formData.fields}');
    print('${AppUrl.baseUrl}${AppUrl.bookedSessions}');

    try {
      final response = await apiClient.post(
        url: AppUrl.bookedSessions,
        params: formData,
        headers: headers,
        baseUrl: AppUrl.baseUrl,
      );
      print('Response status: ${response.statusCode}');
      print('Response data: ${response.data}');
      return response;
    } catch (e) {
      print('Error in bookSessionMethod: $e');
      rethrow;
    }
  }

  Future<Response> getBookedSessions() {
    var headers = {
      'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
      'token': AppConstant.getUserToken,
    };

    return apiClient.post(
      url: AppUrl.getBookedSessions,
      headers: headers,
      baseUrl: AppUrl.baseUrl,
      params: FormData.fromMap({'listing': '', 'page_no': '', 'limit': '80'}),
    );
  }

  Future<Response> cancelBooking({required String bookingId}) async {
    SharedPreferences sp = await SharedPreferences.getInstance();

    var headers = {
      'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
      'token': AppConstant.getUserToken,
    };

    final formData = FormData.fromMap({
      'booking_id': bookingId,
      'reason': 'koye bhi reason',
    });

    return apiClient.post(
      url: AppUrl.cancelBookedSessions,
      params: formData,
      headers: headers,
      baseUrl: AppUrl.baseUrl,
    );
  }

  Future<Response> getConsultantData({FormData? params}) async {
    try {
      final response = await apiClient.post(
        url: AppUrl.getConsultant,
        params: params,
        baseUrl: AppUrl.baseUrl,
        headers: {
          'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
          'token': AppConstant.getUserToken,
        },
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> updatePassword({
    required String email,
    required String verificationCode,
    required String newPassword,
    required String newPasswordConfirmation,
  }) async {
    final formData = FormData.fromMap({
      'email': email,
      'verification_code': verificationCode,
      'new_password': newPassword,
      'new_password_confirmation': newPasswordConfirmation,
    });

    try {
      return await apiClient.post(
        url: '/guest/verify_forget_email',
        params: formData,
        baseUrl: AppUrl.baseUrl,
        headers: {'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR'},
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> getBooktemplates({FormData? params}) {
    return apiClient.post(
      url: AppUrl.booktemplateslisting,
      params: params,
      baseUrl: AppUrl.baseUrl,
      headers: {
        'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
        'token': AppConstant.getUserToken,
      },
    );
  }

  Future<Response> SendEmail({required String id, required String type}) async {
    // or wherever you store it
    final formData = FormData.fromMap({'id': id, 'type': type});

    try {
      return await apiClient.post(
        url: AppUrl.Send_Email,
        params: formData,
        baseUrl: AppUrl.baseUrl,
        headers: {
          'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
          'token': AppConstant.getUserToken,
        },
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> getTemplateCategoryData({FormData? params}) {
    return apiClient.post(
      url: AppUrl.gettemplatecategory,
      params: params,
      baseUrl: AppUrl.baseUrl,
      headers: {
        'key': 'EX3hAgMaIMjtRDhOoodZXSF8anBDUR',
        'token': AppConstant.getUserToken,
      },
    );
  }
}

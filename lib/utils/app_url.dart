class AppUrl {
  static String baseUrl = "https://wealthyheels.com/admin/api";

  static String login = "/guest/signin_email";

  static const String sessionListing = '/session/search_session';
  static const String bookedSessions = '/session/book_session';
  static const String getBookedSessions = '/player/player_my_trainings';
  static const String cancelBookedSessions = '/session/cancel_booking';
  static const String Send_Email = '/shops/send-link';

  static String register = "/guest/signup_email";

  static String forgotPassword = "/guest/forgot_password_email";
  static String resendOtp = "/guest/send_code_again_email";
  static String verifyOtp = "/guest/verify_email";

  static String getHomeData = "/home/listing";

  static String bookListing = "/books/listing";
  static String shopListing = "/shops/listing";
  static String booktemplateslisting = "/book-templates/listing";
  static String gettemplatecategory = "/book-templates/categories";

  static String bookCategory = "/books/categories";
  static String shopCategory = "/shops/categories";

  static String courseCategory = "/courses/categories";
  static String courseListing = "/courses/listing";
  static String communityListing = "/community-text/listing";
  static String communityCategory = "/community-text/categories";

  static String profile = "/profile/edit_profile";
  static String aboutUs = "/static-pages/listing";
  static String getConsultant = "/user/get_consultants";

  //static String changePassword = "auth/resetPassword";

  static String changePassword = "/user/change_password";

  static String logoutUrl = "auth/logout";

  // static String f = "";
}

class AppUrl {
  static const String baseUrl = "http://51.20.227.199";
  static const String imageUrl = "https://bioyapp.s3.us-east-2.amazonaws.com/";

  static const String fourSquareBaseUrl = "http://api.foursquare.com/v2";

  static const String fourSquareOAuthToken =
      "3HZGKSLQKW1LDF2K1SHAJADRPUGVWMY3AMAIRT0N42MRD4AR";

  //Auth user and Vendor URLs
  static const String register = "$baseUrl/api/auth/register";
  static const String verifyOtp = "$baseUrl/api/otp/verify-otp";
  static const String createProfile = "$baseUrl/api/auth/create-profile";
  static const String changePassword = "$baseUrl/api/auth/change-password";
  static const String resendOtp = "$baseUrl/api/otp/generate-otp";
  static const String forgotPassword = "$baseUrl/api/otp/send-otp";
  static const String verifyForgotOtp = "$baseUrl/api/otp/verify-fogot-otp";
  static const String vibes = "$baseUrl/api/user/get-vibes";
  static const String getCategories = "$baseUrl/api/user/get-categories";
  static const String getPreferences = "$baseUrl/api/user/get-prefences";
  static const String setMood = "$baseUrl/api/user/create-set-mood";
  static const String login = "$baseUrl/api/auth/login";
  static const String updateUserProfile = "$baseUrl/api/auth/update-profile";
  static const String verifyToken = "$baseUrl/api/auth/verify-token";
  static const String toggleNotification =
      "$baseUrl/api/user/update-notification-status";
  static const String deleteAccount = "$baseUrl/api/auth/deleteAccount";

  // vendor service URLs
  static const String createService = "$baseUrl/api/service/create-service";
  static const String updateService = "$baseUrl/api/service/update-service";
  static const String getServices = "$baseUrl/api/service/get-service";
  static const String deleteServices = "$baseUrl/api/service/delete-service";

  //
  static const String clickCount = "$baseUrl/api/service/clickCount/";

  // Events URLs
  static const String getMyEvents =
      "$baseUrl/api/event/get-user-events?status=";
  static const String createMyEvents = "$baseUrl/api/event/add-event";
  static const String updateMyEvents = "$baseUrl/api/event/update-event";
  static const String deleteMyEvents = "$baseUrl/api/event/delete-event";

  // Report URLs
  static const String report = "$baseUrl/api/report/create-report";

  // Search URLs
  static const String searchServices = "$baseUrl/api/service/search";

  // Get Services By Category URL
  static const String getServicesByCategory =
      "$baseUrl/api/service/get-services-by-status";
  static const String makeFavoriteService =
      "$baseUrl/api/service/favoritestoggle";
  static const String getFavoriteService = "$baseUrl/api/service/favoriteslist";
  static const String getServiceDetailsById =
      "$baseUrl/api/service/get-service-for-booking";

  // filter services URL
  static const String filterServices = "$baseUrl/api/service/filter-services";

  // Booking services URL
  static const String bookingServices = "$baseUrl/api/service/createBooking";
  static const String getBookingService =
      "$baseUrl/api/service/getBookings?status=";
  static const String cancelBooking = "$baseUrl/api/service/cancelBooking";
  static const String ratingServices =
      "$baseUrl/api/service/createBookingReview";

  // get review URLs
  static const String getReviews = "$baseUrl/api/service/getReviews";

  // Get Analytics URLs
  static const String analytics = "$baseUrl/api/service/servicesAnalytics";

  // Get Recommendations URLs
  static const String getRecommendations =
      "$baseUrl/api/service/get-recommendations";
  // notification URL

  static const String notification =
      "$baseUrl/api/notification/getNotifications";

  // Four Square Recommendations URLs
  static const String getFourSquareRecommendations =
      "$fourSquareBaseUrl/search/recommendations";
  static const String getFourSquareRecommendationsDetails =
      "$fourSquareBaseUrl/venues/";

  // Session URLs
  static const String createSeassion = "$baseUrl/api/session/sessionCreate";
  static const String joinSeassion = "$baseUrl/api/session/joinsession";
  static const String removeUserFromSeassion =
      "$baseUrl/api/session/removeUserFromSession";
  static const String getMySessions = "$baseUrl/api/session/getmysessions";
  static const String getMyJoinedSessions =
      "$baseUrl/api/session/myjoinedsessions";
  static const String sendSessionsInvitaion =
      "$baseUrl/api/session/sendinvitation";

  static const String leaveSession =
      "$baseUrl/api/session/leaveUserFromSession";
  static const String removeUserFromSession =
      "$baseUrl/api/session/removeUserFromSession";
  static const String endSession = "$baseUrl/api/session/endsession";
  static const String startsession = "$baseUrl/api/session/startsession";
  static const String getMySessionsDetailsById =
      "$baseUrl/api/session/getSessionDetailsById";
  static const String getMySessionsRecommendationsBySessionId =
      "$baseUrl/api/session/get-recommendations?sessionId=";

  // search user URL
  static const String searchUserByName = "$baseUrl/api/user/getusersbyusername";

  // Session Chat URLs
  static const String sendMessage = "$baseUrl/api/message/send";
  static const String votePoll = "$baseUrl/api/message/votePoll";
  static const String deleteMessageForMe =
      "$baseUrl/api/message/deleteMessage/messageId";
  static const String getMessagesBySessionId =
      "$baseUrl/api/message/getMessages?sessionId=";
  static const String getPollDetails = "$baseUrl/api/message/get-poll-details";
  static const String endPoll = "$baseUrl/api/message/update-poll-result";

  // demo
  static const String userList = "$baseUrl/api/users?page=2";
}

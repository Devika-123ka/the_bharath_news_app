class ApiConstants {
  ApiConstants._();
  static const String domin = 'http://3.109.145.116:3200/';
  static const String BaseUrl = "${domin}api/v1/";

  static const String privacyPolicy = "${domin}privacy/policy";
  static const String termsandconditions = "${domin}termsandconditions";
  static const String aboutUs = "${domin}aboutus";
  static const String contactUs = "${domin}contactus";
  static const String fAQ = "${domin}faq";

  static const String contentType = 'application/json';
  static const String sentOtpEndpoint = "user/sendOtp";
  static const String verifyOtpEndpoint = "user/verifyOtp";
  static const String allNewsEndPoint = "news/getAllNewsBYUser";
  static const String addStatesEndPoint = "user/getStatesAndDistricts";
  static const String addKycDetailsEndPoint = "user/informationUpdate";
  static const String addCategoryDetailsEndPoint = "category/getAllCatgories";
  static const String addLikeEndPoint = "news/likesAddingToFeed";
  static const String deleteLikeEndPoint = "news/deleteLike";
  static const String profileUpdate = "user/profileUpdate";
  static const String getProfile = "user/getProfileDetails";
  static const String getAllMyLikes = "news/getAllMyLikes";
  static const String getMyPostsActiveAndInActive =
      "news/getMyPostsActiveAndInActive";
  static const String addFeedEndPoint = "news/postAdding";
  static const String notificationEndPoint =
      'notifications/getAllNotifications';
  static const String notificationcountEndPoint =
      "notifications/getNotificationsCount";
  static const String notificationUpdateEndpoint = "notifications/statusUpdate";
  static const String reportEndpoint = "reports/reportsAdding";
  static const String getFollowedEndPoint = "news/getMyFollwers";
  static const String getMyPollsEndPoint = "news/getMyPolls";
  static const String addVoteEndPoint = "news/votesAddingToFeed";
  static const String addPreferenceEndPoint = "userPreferences/adding";
  static const String termsendpoint = "user/getAppContentWithType";
  static const String feedViewEndPoint = "news/createView";
  static const String searchNewsEndpoint = "news/searchNews";
  static const String dontRecommendedEndPoint = "news/dontRecommendedPosts";
  static const String accountDeleteEndPoint = 'user/accountDelete';
  static const String getAddPreferenceEndPoint =
      'userPreferences/getMyPreferences';
  static const String getFaqEndPoint = "user/getAllQuestionAndAnswers";
  static const String feedsharedEndpoint = "news/feedSharing";
static const String getPostUserPollsEndPoint = "news/getOtherUserPosts";
static const String addingPollVoteEndPoint="news/pollOptionsAddingToFeed";
}

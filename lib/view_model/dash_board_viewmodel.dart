import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/Entity/poll_voting_entity.dart';
import '../models/Entity/feed_view_entity.dart';
import '../models/Entity/news_search_entity.dart';
import '../models/Entity/add_vote_entity.dart';
import '../utils/loaders.dart';
import '../utils/sucess_alert_dialog.dart';
import 'create_feed_viewmodel.dart';
import 'notification_viewmodel.dart';
import 'all_feeds_viewmodel.dart';
import 'kyc_detail_update_viewmodel.dart';
import 'likes_view_model.dart';
import '../data/local_storage.dart';
import '../models/Entity/all_news_entity.dart';
import '../models/Entity/like_entity.dart';
import '../models/response/all_news_resp.dart';
import '../repository/feed_repository.dart';
import 'profile_view_model.dart';

class DashBoardViewModel extends ChangeNotifier {
  final feedRepository = FeedRepository();

  bool isBottomNavigationBarVisible = true;
  bool isVoteNow = false;
  bool isSearch = false;
  bool isPostUserProfile = false;
  int screenIndex = 2;
  int selectedIndex = 0;
  bool navigatorSearchToUserProfile = false;
  int get fetchCurrentScreenIndex => screenIndex;
  TextEditingController searchController = TextEditingController();
  List<NewsResponse> newsData = [];
  List<NewsResponse> searchData = [];
  NewsResponse? currentFeed;
  List<String> readTheNewsFeeds = [];
     List<String> commonAnswers = [];
  bool isnavigationbarvisible = true;
  bool isvotedpoll = false;
  bool isSubmitButtonVisible = false;
  var pageController = PageController();
  dynamic limitCount = 10;
  int pagenumber = 1;
  int totalPagecount = 0;
  List<String> selectedPollList = [];

  void bottomnavigationbar() {
    if (selectedPollList.isEmpty) {
      isBottomNavigationBarVisible = true;
      isSubmitButtonVisible = false;
    } else {
      isBottomNavigationBarVisible = false;
      isSubmitButtonVisible = true;
    }
    notifyListeners();
  }

  void ontappingsubmitbutton(String? question, String? postId, context) {
    addpollVotes(question, postId, context);
    //selectedPollList.clear();
    isBottomNavigationBarVisible = true;
    isSubmitButtonVisible = false;
    isvotedpoll = true;
    notifyListeners();
  }

  DashBoardViewModel() {
    addScrollListner();
     initializeSelectedPollList(); // Initialize selectedPollList
    getAllFeeds(pagenumber, limitCount);
  }
  addScrollListner() {
    pageController.addListener(pagination);
  }

  pagination() {
    if ((pageController.position.pixels ==
        pageController.position.maxScrollExtent)) {
      pagenumber++;
      getAllFeeds(pagenumber, limitCount);
    }
  }


  Future<void> getAllFeeds(int page, int limit) async {
    readTheNewsFeeds.clear();
    final userId = await LocalStorageClass.getUserId();
    if (page == totalPagecount) {
      CircularProgressIndicator();
    }
    final result = await feedRepository.allNewsList(AllNewsEntity(
        page: page.toString(), size: limit.toString(), createdById: userId));
    if (result.status == 200) {
      totalPagecount = result.count ?? 0;
      if (pagenumber != 1) {
        newsData.addAll(result.response ?? []);
        List<String> findCommonAnswers() {
 
    if (result.response!.first.pollOptions!.first. answersList != null && result.response!.first.selectedPollOptions!.first.answersList != null) {
      for (var answer in result.response!.first.pollOptions!.first. answersList!) {
        if (result.response!.first.selectedPollOptions!.first.answersList!.contains(answer.answer)) {
          commonAnswers.add(answer.answer!);
        }
      }
    }
   print(commonAnswers);
    return commonAnswers;
  
  
  }
      } else {
        newsData = result.response ?? [];
      }
      
    }
    notifyListeners();
  }

  void toggleBottomNavigationBar() {
    isBottomNavigationBarVisible = !isBottomNavigationBarVisible;
    notifyListeners();
  }

  screensBackAction({int? index}) {
    screenIndex = index ?? 2;
    isSearch = false;
    notifyListeners();
  }

  searchScreenDefaultBackAction(BuildContext context) {
    Navigator.pop(context);
    isPostUserProfile = false;
    isSearch = false;
    searchData.clear();
    searchController.clear();
    notifyListeners();
  }

  void updateScreenIndex(int newIndex, BuildContext context) {
    screenIndex = newIndex;
    notifyListeners();
    getTheDetails(newIndex, context);
  }

  getTheDetails(int index, BuildContext context) {
    switch (index) {
      case 0:
        Provider.of<LikesViewModel>(context, listen: false).getMyLikesList();
        Provider.of<LikesViewModel>(context, listen: false).getMyPolls();
        Provider.of<LikesViewModel>(context, listen: false).getMyFollowers();
        break;
      case 1:
        Provider.of<KycDetailsUpdate>(context, listen: false)
            .getProfileDetails();
        Provider.of<AllFeedsViewModel>(context, listen: false)
            .getCreateNewsActive();
        Provider.of<CreateFeedViewModel>(context, listen: false)
            .getAllPreferencesdata();
        break;
      case 2:
        getAllFeeds(pagenumber, limitCount);
        Provider.of<NotificationViewModel>(context, listen: false)
            .getNotificationCount();
        break;
      case 3:
        Provider.of<NotificationViewModel>(context, listen: false)
            .response
            ?.response = 0;

        Provider.of<NotificationViewModel>(context, listen: false)
            .getMyNotification();
        Provider.of<NotificationViewModel>(context, listen: false)
            .getNotificationCount();

        break;
      case 4:
        Provider.of<ProfileViewModel>(context, listen: false)
            .getProfileDetails();
        break;
      default:
    }
  }

  voteNowUpdate(bool votenow) {
    isVoteNow = votenow;
    notifyListeners();
  }

  Future updateTheNewsFeedLike(
      bool isIncrement, String? FeedId, List<NewsResponse> newsObject) async {
    final post = newsObject.firstWhere((p) => p.id == FeedId);
    post.isLike = isIncrement ? true : false;
    post.likeCount = isIncrement ? post.likeCount! + 1 : post.likeCount! - 1;
    notifyListeners();
  }

  Future updateThePollVoteType(
      String votetype, String? pollId, List<NewsResponse> newsObject) async {
    final post = newsObject.firstWhere((p) => p.id == pollId);
    post.voteType = votetype;
    post.yesVotesCount =
        votetype == 'Yes' ? post.yesVotesCount! + 1 : post.yesVotesCount;
    post.maybeVotesCount =
        votetype == 'Maybe' ? post.maybeVotesCount! + 1 : post.maybeVotesCount;
    post.noVotesCount =
        votetype == 'No' ? post.noVotesCount! + 1 : post.noVotesCount;
    notifyListeners();
  }

  Future<void> newsLike(String? postId) async {
    updateTheNewsFeedLike(true, postId, isSearch ? searchData : newsData);
    final userId = await LocalStorageClass.getUserId();
    final result = await feedRepository
        .addLike(LikeEntity(postId: postId, createdById: userId));
    if (result.status == 200) {}
    notifyListeners();
  }

  Future<void> newsUnLike(String? postId) async {
    updateTheNewsFeedLike(false, postId, isSearch ? searchData : newsData);
    final userId = await LocalStorageClass.getUserId();
    final result = await feedRepository
        .deleteLike(LikeEntity(postId: postId, createdById: userId));
    if (result.status == 200) {}
    notifyListeners();
  }

  Future<void> addVotes(String? voteType, String? postId, context) async {
    final userId = await LocalStorageClass.getUserId();
    final result = await feedRepository.addvote(AddVoteEntity(
      createdById: userId,
      postId: postId,
      voteType: voteType,
    ));
    if (result.status == 200) {
      updateThePollVoteType(
          voteType ?? '', postId, isSearch ? searchData : newsData);
      showSnackBarMessage(context, result.message ?? "");
    }
    notifyListeners();
  }

  Future<void> readTheNews(String? postId) async {
    final isRead =
        readTheNewsFeeds.where((element) => element == postId).toList().isEmpty;
    final userId = await LocalStorageClass.getUserId();
    if (isRead) {
      readTheNewsFeeds.add(postId ?? '');
      await feedRepository
          .feedView(FeedViewEntity(createdById: userId, postId: postId));
      print('readTheNewsFeeds......................$readTheNewsFeeds');
    } else {
      print('isRead.........................');
    }
  }

  Future<void> searchNewsList(BuildContext context) async {
    final userId = await LocalStorageClass.getUserId();
    Loaders.circularShowLoader(context);
    final result = await feedRepository.searchNews(NewsSearchEntity(
        page: "1",
        size: "100",
        search: searchController.text,
        createdById: userId));
    Loaders.circularHideLoader(context);
    if (result.status == 200) {
      isSearch = true;
      searchData = result.response ?? [];
    }
    notifyListeners();
  }

  Future updateTheIsPollOption(String? pollId) async {
    final post = newsData.firstWhere((p) => p.id == pollId);
    post.isPollOption = 1;
    notifyListeners();
  }

  Future<void> addpollVotes(String? question, String? postId, context) async {
    final userId = await LocalStorageClass.getUserId();
    final result = await feedRepository.addpollvote(
        PollVotingEntity(postId: postId, userId: userId, pollOptions: [
      PollQuestionAnswer(question: question, answersList: selectedPollList),
    ]));
    if (result.status == 200) {
      updateTheIsPollOption(postId);
    }
    notifyListeners();
  }
Future<void> initializeSelectedPollList() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  List<String>? selectedOptions = prefs.getStringList('selectedOptions_${currentFeed?.id}');
  if (selectedOptions != null) {
    selectedPollList = selectedOptions;
    print('Selected options loaded: $selectedPollList');
  }
}

// ...

Future<void> saveSelectedOptions(List<String> selectedOptions) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setStringList('selectedOptions_${currentFeed?.id}', selectedOptions);
  print('Selected options saved: $selectedOptions');
}
}

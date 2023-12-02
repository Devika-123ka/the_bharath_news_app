import 'all_news_resp.dart';

class CreatedNewsActiveResponse {
  int? status;
  String? message;
  List<NewsResponse>? response;
  int? count;

  CreatedNewsActiveResponse(
      {this.status, this.message, this.response, this.count});

  CreatedNewsActiveResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['response'] != null) {
      response = <NewsResponse>[];
      json['response'].forEach((v) {
        response!.add(new NewsResponse.fromJson(v));
      });
    }
    count = json['count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.response != null) {
      data['response'] = this.response!.map((v) => v.toJson()).toList();
    }
    data['count'] = this.count;
    return data;
  }
}

class ActiveResponse {
  String? id;
  String? title;
  String? content;
  String? createdById;
  String? contentType;
  String? thumbNail;
  String? youTubeUrl;
  String? status;
  String? category;
  String? feedType;
  String? stage;
  String? createdAt;
  int? likeCount;
  int? sharesCount;
 dynamic isLike;
  int? yesVotesCount;
  int? noVotesCount;
  int? maybeVotesCount;
  dynamic isMayBeVote;
  dynamic isYesVote;
  dynamic isNoVote;
  User? user;

  ActiveResponse(
      {this.id,
      this.title,
      this.content,
      this.createdById,
      this.contentType,
      this.thumbNail,
      this.youTubeUrl,
      this.status,
      this.category,
      this.feedType,
      this.stage,
      this.createdAt,
      this.likeCount,
      this.sharesCount,
      this.isLike,
      this.yesVotesCount,
      this.noVotesCount,
      this.maybeVotesCount,
      this.isMayBeVote,
      this.isYesVote,
      this.isNoVote,
      this.user});

  ActiveResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    content = json['content'];
    createdById = json['createdById'];
    contentType = json['contentType'];
    thumbNail = json['thumbNail'];
    youTubeUrl = json['youTubeUrl'];
    status = json['status'];
    category = json['category'];
    feedType = json['feedType'];
    stage = json['stage'];
    createdAt = json['createdAt'];
    likeCount = json['likeCount'];
    sharesCount = json['sharesCount'];
    isLike = json['isLike'];
    yesVotesCount = json['yesVotesCount'];
    noVotesCount = json['noVotesCount'];
    maybeVotesCount = json['maybeVotesCount'];
    isMayBeVote = json['isMayBeVote'];
    isYesVote = json['isYesVote'];
    isNoVote = json['isNoVote'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['content'] = this.content;
    data['createdById'] = this.createdById;
    data['contentType'] = this.contentType;
    data['thumbNail'] = this.thumbNail;
    data['youTubeUrl'] = this.youTubeUrl;
    data['status'] = this.status;
    data['category'] = this.category;
    data['feedType'] = this.feedType;
    data['stage'] = this.stage;
    data['createdAt'] = this.createdAt;
    data['likeCount'] = this.likeCount;
    data['sharesCount'] = this.sharesCount;
    data['isLike'] = this.isLike;
    data['yesVotesCount'] = this.yesVotesCount;
    data['noVotesCount'] = this.noVotesCount;
    data['maybeVotesCount'] = this.maybeVotesCount;
    data['isMayBeVote'] = this.isMayBeVote;
    data['isYesVote'] = this.isYesVote;
    data['isNoVote'] = this.isNoVote;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }
}

class User {
  String? email;
  String? firstName;
  String? lastName;
  String? id;
  String? displayName;
  String? profileImage;

  User(
      {this.email,
      this.firstName,
      this.lastName,
      this.id,
      this.displayName,
      this.profileImage});

  User.fromJson(Map<String, dynamic> json) {
    email = json['email'];
    firstName = json['firstName'];
    lastName = json['LastName'];
    id = json['id'];
    displayName = json['displayName'];
    profileImage = json['profileImage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['email'] = this.email;
    data['firstName'] = this.firstName;
    data['LastName'] = this.lastName;
    data['id'] = this.id;
    data['displayName'] = this.displayName;
    data['profileImage'] = this.profileImage;
    return data;
  }
}
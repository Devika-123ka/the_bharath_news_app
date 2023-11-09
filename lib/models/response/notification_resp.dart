class NotificationResp {
  int? status;
  String? message;
  List<NotificationResponse>? response;

  NotificationResp({this.status, this.message, this.response});

  NotificationResp.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['response'] != null) {
      response = <NotificationResponse>[];
      json['response'].forEach((v) {
        response!.add(new NotificationResponse.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.response != null) {
      data['response'] = this.response!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class NotificationResponse {
  String? userId;
  String? message;
  String? status;
  String? createdAt;
  LikedByDetails? likedByDetails;
  NewsPost? newsPost;

  NotificationResponse(
      {this.userId,
      this.message,
      this.status,
      this.createdAt,
      this.likedByDetails,
      this.newsPost});

  NotificationResponse.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    message = json['message'];
    status = json['status'];
    createdAt = json['createdAt'];
    likedByDetails = json['likedByDetails'] != null
        ? new LikedByDetails.fromJson(json['likedByDetails'])
        : null;
    newsPost = json['newsPost'] != null
        ? new NewsPost.fromJson(json['newsPost'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userId'] = this.userId;
    data['message'] = this.message;
    data['status'] = this.status;
    data['createdAt'] = this.createdAt;
    if (this.likedByDetails != null) {
      data['likedByDetails'] = this.likedByDetails!.toJson();
    }
    if (this.newsPost != null) {
      data['newsPost'] = this.newsPost!.toJson();
    }
    return data;
  }
}

class LikedByDetails {
  String? email;
  String? firstName;
  String? lastName;
  String? id;
  String? displayName;
  String? profileImage;

  LikedByDetails(
      {this.email,
      this.firstName,
      this.lastName,
      this.id,
      this.displayName,
      this.profileImage});

  LikedByDetails.fromJson(Map<String, dynamic> json) {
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

class NewsPost {
  String? id;
  String? title;
  String? content;
  String? contentType;
  String? thumbNail;
  String? youTubeUrl;
  String? status;
  String? category;
  String? feedType;
  String? stage;
  String? createdAt;
  String? createdById;
  int? likeCount;
  bool? isLike;
  int? yesVotesCount;
  int? noVotesCount;
  int? maybeVotesCount;
  dynamic isMayBeVote;
  dynamic isYesVote;
  dynamic isNoVote;
  User? user;

  NewsPost(
      {this.id,
      this.title,
      this.content,
      this.contentType,
      this.thumbNail,
      this.youTubeUrl,
      this.status,
      this.category,
      this.feedType,
      this.stage,
      this.createdAt,
      this.createdById,
      this.likeCount,
      this.isLike,
      this.yesVotesCount,
      this.noVotesCount,
      this.maybeVotesCount,
      this.isMayBeVote,
      this.isYesVote,
      this.isNoVote,
      this.user});

  NewsPost.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    content = json['content'];
    contentType = json['contentType'];
    thumbNail = json['thumbNail'];
    youTubeUrl = json['youTubeUrl'];
    status = json['status'];
    category = json['category'];
    feedType = json['feedType'];
    stage = json['stage'];
    createdAt = json['createdAt'];
    createdById = json['createdById'];
    likeCount = json['likeCount'];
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
    data['contentType'] = this.contentType;
    data['thumbNail'] = this.thumbNail;
    data['youTubeUrl'] = this.youTubeUrl;
    data['status'] = this.status;
    data['category'] = this.category;
    data['feedType'] = this.feedType;
    data['stage'] = this.stage;
    data['createdAt'] = this.createdAt;
    data['createdById'] = this.createdById;
    data['likeCount'] = this.likeCount;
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
  String? phoneNumber;
  String? displayName;
  String? profileImage;

  User(
      {this.email,
      this.firstName,
      this.lastName,
      this.phoneNumber,
      this.displayName,
      this.profileImage});

  User.fromJson(Map<String, dynamic> json) {
    email = json['email'];
    firstName = json['firstName'];
    lastName = json['LastName'];
    phoneNumber = json['phoneNumber'];
    displayName = json['displayName'];
    profileImage = json['profileImage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['email'] = this.email;
    data['firstName'] = this.firstName;
    data['LastName'] = this.lastName;
    data['phoneNumber'] = this.phoneNumber;
    data['displayName'] = this.displayName;
    data['profileImage'] = this.profileImage;
    return data;
  }
}

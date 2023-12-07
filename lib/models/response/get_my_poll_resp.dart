class PollsResp {
  int? status;
  String? message;
  List<PollResponse>? response;
  int? count;

  PollsResp({this.status, this.message, this.response, this.count});

  PollsResp.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['response'] != null) {
      response = <PollResponse>[];
      json['response'].forEach((v) {
        response!.add(new PollResponse.fromJson(v));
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

class PollResponse {
  String? createdAt;
  bool? isVote;
  String? voteType;
  NewsPost? newsPost;

  PollResponse({this.createdAt, this.isVote, this.voteType, this.newsPost});

  PollResponse.fromJson(Map<String, dynamic> json) {
    createdAt = json['createdAt'];
    isVote = json['isVote'];
    voteType = json['voteType'];
    newsPost = json['newsPost'] != null
        ? new NewsPost.fromJson(json['newsPost'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['createdAt'] = this.createdAt;
    data['isVote'] = this.isVote;
    data['voteType'] = this.voteType;
    if (this.newsPost != null) {
      data['newsPost'] = this.newsPost!.toJson();
    }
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
  int? isMayBeVote;
  int? isYesVote;
  int? isNoVote;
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
  String? id;

  User(
      {this.email,
      this.firstName,
      this.lastName,
      this.phoneNumber,
      this.displayName,
      this.profileImage,
      this.id});

  User.fromJson(Map<String, dynamic> json) {
    email = json['email'];
    firstName = json['firstName'];
    lastName = json['LastName'];
    phoneNumber = json['phoneNumber'];
    displayName = json['displayName'];
    profileImage = json['profileImage'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['email'] = this.email;
    data['firstName'] = this.firstName;
    data['LastName'] = this.lastName;
    data['phoneNumber'] = this.phoneNumber;
    data['displayName'] = this.displayName;
    data['profileImage'] = this.profileImage;
    data['id'] = this.id;
    return data;
  }
}

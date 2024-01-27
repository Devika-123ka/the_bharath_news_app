class AllNewsResp {
  int? status;
  String? message;
  List<NewsResponse>? response;
  int? count;

  AllNewsResp({this.status, this.message, this.response, this.count});

  AllNewsResp.fromJson(Map<String, dynamic> json) {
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

class NewsResponse {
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
  String? district;
  String? updatedAt;
  String? shareUrl;
  List<PollOptions>? pollOptions;
  int? likeCount;
  int? sharesCount;
  bool? isLike;
  int? yesVotesCount;
  int? noVotesCount;
  int? maybeVotesCount;
  dynamic isMayBeVote;
  dynamic isYesVote;
  dynamic isNoVote;
  dynamic voteType;
  dynamic isView;
  dynamic isPollOption;
  List<SelectedPollOptions>? selectedPollOptions;
  User? user;

  NewsResponse(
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
      this.district,
      this.updatedAt,
      this.shareUrl,
      this.pollOptions,
      this.likeCount,
      this.sharesCount,
      this.isLike,
      this.yesVotesCount,
      this.noVotesCount,
      this.maybeVotesCount,
      this.isMayBeVote,
      this.isYesVote,
      this.isNoVote,
      this.voteType,
      this.isView,
      this.isPollOption,
      this.selectedPollOptions,
      this.user});

  NewsResponse.fromJson(Map<String, dynamic> json) {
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
    district = json['district'];
    updatedAt = json['updatedAt'];
    shareUrl = json['shareUrl'];
     if (json['SelectedPollOptions'] != null) {
      selectedPollOptions = <SelectedPollOptions>[];
      json['SelectedPollOptions'].forEach((v) {
        selectedPollOptions!.add(new SelectedPollOptions.fromJson(v));
      });
    }
    if (json['pollOptions'] != null) {
      if (json['pollOptions'] is List) {
        pollOptions = <PollOptions>[];
        (json['pollOptions'] as List).forEach((v) {
          pollOptions!.add(new PollOptions.fromJson(v));
        });
      }
    }
    likeCount = json['likeCount'];
    sharesCount = json['sharesCount'];
    isLike = json['isLike'];
    yesVotesCount = json['yesVotesCount'];
    noVotesCount = json['noVotesCount'];
    maybeVotesCount = json['maybeVotesCount'];
    isMayBeVote = json['isMayBeVote'];
    isYesVote = json['isYesVote'];
    isNoVote = json['isNoVote'];
    voteType = json['voteType'];
    isView = json['isView'];
    isPollOption = json['isPollOption'];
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
    data['district'] = this.district;
    data['updatedAt'] = this.updatedAt;
    data['shareUrl'] = this.shareUrl;
    if (this.pollOptions != null) {
      data['pollOptions'] = this.pollOptions!.map((v) => v.toJson()).toList();
    }
    data['likeCount'] = this.likeCount;
    data['sharesCount'] = this.sharesCount;
    data['isLike'] = this.isLike;
    data['yesVotesCount'] = this.yesVotesCount;
    data['noVotesCount'] = this.noVotesCount;
    data['maybeVotesCount'] = this.maybeVotesCount;
    data['isMayBeVote'] = this.isMayBeVote;
    data['isYesVote'] = this.isYesVote;
    data['isNoVote'] = this.isNoVote;
    data['voteType'] = this.voteType;
    data['isView'] = this.isView;
    if (this.selectedPollOptions != null) {
      data['SelectedPollOptions'] =
          this.selectedPollOptions!.map((v) => v.toJson()).toList();
    }
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    data['isPollOption'] = this.isPollOption;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }
}

class PollOptions {
  String? question;
  List<AnswersList>? answersList;

  PollOptions({this.question, this.answersList});

  PollOptions.fromJson(Map<String, dynamic> json) {
    question = json['question'];
    if (json['answersList'] != null) {
      answersList = <AnswersList>[];
      json['answersList'].forEach((v) {
        answersList!.add(new AnswersList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['question'] = this.question;
    if (this.answersList != null) {
      data['answersList'] = this.answersList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class AnswersList {
  String? type;
  String? answer;

  AnswersList({this.type, this.answer});

  AnswersList.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    answer = json['answer'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['type'] = this.type;
    data['answer'] = this.answer;
    return data;
  }
}
class SelectedPollOptions {
  String? question;
  List<String>? answersList;

  SelectedPollOptions({this.question, this.answersList});

  SelectedPollOptions.fromJson(Map<String, dynamic> json) {
    question = json['question'];
    answersList = json['answersList'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['question'] = this.question;
    data['answersList'] = this.answersList;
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
  String? adharFullName;

  User(
      {this.email,
      this.firstName,
      this.lastName,
      this.id,
      this.displayName,
      this.profileImage,
      this.adharFullName});

  User.fromJson(Map<String, dynamic> json) {
    email = json['email'];
    firstName = json['firstName'];
    lastName = json['LastName'];
    id = json['id'];
    displayName = json['displayName'];
    profileImage = json['profileImage'];
    adharFullName = json['adharFullName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['email'] = this.email;
    data['firstName'] = this.firstName;
    data['LastName'] = this.lastName;
    data['id'] = this.id;
    data['displayName'] = this.displayName;
    data['profileImage'] = this.profileImage;
    data['adharFullName'] = this.adharFullName;
    return data;
  }
}

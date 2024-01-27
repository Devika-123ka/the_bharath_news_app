class PollVotingEntity {
  String? postId;
  String? userId;
  List<PollQuestionAnswer>? pollOptions;

  PollVotingEntity({this.postId, this.userId, this.pollOptions});

  PollVotingEntity.fromJson(Map<String, dynamic> json) {
    postId = json['postId'];
    userId = json['userId'];
    if (json['pollOptions'] != null) {
      pollOptions = <PollQuestionAnswer>[];
      json['pollOptions'].forEach((v) {
        pollOptions!.add(new PollQuestionAnswer.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['postId'] = this.postId;
    data['userId'] = this.userId;
    if (this.pollOptions != null) {
      data['pollOptions'] = this.pollOptions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class PollQuestionAnswer {
  String? question;
  List<String>? answersList;

  PollQuestionAnswer({this.question, this.answersList});

  PollQuestionAnswer.fromJson(Map<String, dynamic> json) {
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

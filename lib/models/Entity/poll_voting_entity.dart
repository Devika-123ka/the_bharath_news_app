class PollVotingEntity {
  String? postId;
  String? userId;
  List<PollOptions>? pollOptions;

  PollVotingEntity({this.postId, this.userId, this.pollOptions});

  PollVotingEntity.fromJson(Map<String, dynamic> json) {
    postId = json['postId'];
    userId = json['userId'];
    if (json['pollOptions'] != null) {
      pollOptions = <PollOptions>[];
      json['pollOptions'].forEach((v) {
        pollOptions!.add(new PollOptions.fromJson(v));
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
  String? answer;

  AnswersList({this.answer});

  AnswersList.fromJson(Map<String, dynamic> json) {
    answer = json['answer'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['answer'] = this.answer;
    return data;
  }
}

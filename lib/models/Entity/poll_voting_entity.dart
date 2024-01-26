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
  List<NoOfAnswersList>? answersList;

  PollQuestionAnswer({this.question, this.answersList});

  PollQuestionAnswer.fromJson(Map<String, dynamic> json) {
    question = json['question'];
    if (json['answersList'] != null) {
      answersList = <NoOfAnswersList>[];
      json['answersList'].forEach((v) {
        answersList!.add(new NoOfAnswersList.fromJson(v));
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

class NoOfAnswersList {
  String? answer;

  NoOfAnswersList({this.answer});

  NoOfAnswersList.fromJson(Map<String, dynamic> json) {
    answer = json['answer'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['answer'] = this.answer;
    return data;
  }
}

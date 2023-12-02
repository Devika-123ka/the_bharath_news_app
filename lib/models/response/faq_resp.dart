class FaqResp {
  int? status;
  String? message;
  List<FaqResponse>? response;

  FaqResp({this.status, this.message, this.response});

  FaqResp.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['response'] != null) {
      response = <FaqResponse>[];
      json['response'].forEach((v) {
        response!.add(new FaqResponse.fromJson(v));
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

class FaqResponse {
  String? id;
  String? question;
  String? answer;

  FaqResponse({this.id, this.question, this.answer});

  FaqResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    question = json['question'];
    answer = json['answer'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['question'] = this.question;
    data['answer'] = this.answer;
    return data;
  }
}

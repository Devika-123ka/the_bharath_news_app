class TermsResp {
  int? status;
  String? message;
  Response? response;

  TermsResp({this.status, this.message, this.response});

  TermsResp.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    response = json['response'] != null
        ? new Response.fromJson(json['response'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.response != null) {
      data['response'] = this.response!.toJson();
    }
    return data;
  }
}

class Response {
  String? id;
  String? contentType;
  String? content;
  String? status;

  Response({this.id, this.contentType, this.content, this.status});

  Response.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    contentType = json['contentType'];
    content = json['content'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['contentType'] = this.contentType;
    data['content'] = this.content;
    data['status'] = this.status;
    return data;
  }
}

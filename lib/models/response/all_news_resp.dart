class AllNewsResp {
  int? status;
  String? message;
  List<Response>? response;
  int? count;

  AllNewsResp({this.status, this.message, this.response, this.count});

  AllNewsResp.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['response'] != null) {
      response = <Response>[];
      json['response'].forEach((v) {
        response!.add(new Response.fromJson(v));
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

class Response {
  String? title;
  String? content;
  String? contentType;
  String? thumbNail;

  Response({this.title, this.content, this.contentType, this.thumbNail});

  Response.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    content = json['content'];
    contentType = json['contentType'];
    thumbNail = json['thumbNail'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['title'] = this.title;
    data['content'] = this.content;
    data['contentType'] = this.contentType;
    data['thumbNail'] = this.thumbNail;
    return data;
  }
}

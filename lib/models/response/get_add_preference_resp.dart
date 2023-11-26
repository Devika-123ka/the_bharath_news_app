class GetAddPreferenceResp {
  int? status;
  String? message;
  GetAddPreferenceResponse? response;

  GetAddPreferenceResp({this.status, this.message, this.response});

  GetAddPreferenceResp.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    response = json['response'] != null
        ? new GetAddPreferenceResponse.fromJson(json['response'])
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

class GetAddPreferenceResponse {
  String? state;
  String? districts;
  String? category;
  String? userId;

  GetAddPreferenceResponse({this.state, this.districts, this.category, this.userId});

  GetAddPreferenceResponse.fromJson(Map<String, dynamic> json) {
    state = json['state'];
    districts = json['districts'];
    category = json['category'];
    userId = json['userId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['state'] = this.state;
    data['districts'] = this.districts;
    data['category'] = this.category;
    data['userId'] = this.userId;
    return data;
  }
}

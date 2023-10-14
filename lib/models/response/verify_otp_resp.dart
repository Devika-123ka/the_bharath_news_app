class VerifyOtpResp {
  int? status;
  String? message;
  bool? accountExist;

  VerifyOtpResp({this.status, this.message, this.accountExist});

  VerifyOtpResp.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    accountExist = json['accountExist'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    data['accountExist'] = this.accountExist;
    return data;
  }
}

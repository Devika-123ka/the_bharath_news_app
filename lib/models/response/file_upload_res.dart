class FileUploadResp {
  String? fileUrl;
  int? status;
  String? message;

  FileUploadResp({this.fileUrl, this.status, this.message});

  FileUploadResp.fromJson(Map<String, dynamic> json) {
    fileUrl = json['fileUrl'];
    status = json['status'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['fileUrl'] = this.fileUrl;
    data['status'] = this.status;
    data['message'] = this.message;
    return data;
  }
}
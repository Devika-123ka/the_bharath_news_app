class TermsEntity {
  String? contentType;

  TermsEntity({this.contentType});

  TermsEntity.fromJson(Map<String, dynamic> json) {
    contentType = json['contentType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['contentType'] = this.contentType;
    return data;
  }
}

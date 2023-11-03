class ReportEntity {
  String? postId;
  String? userId;
  String? reason;
  String? description;
  String? reportType;

  ReportEntity(
      {this.postId,
      this.userId,
      this.reason,
      this.description,
      this.reportType});

  ReportEntity.fromJson(Map<String, dynamic> json) {
    postId = json['postId'];
    userId = json['userId'];
    reason = json['reason'];
    description = json['description'];
    reportType = json['reportType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['postId'] = this.postId;
    data['userId'] = this.userId;
    data['reason'] = this.reason;
    data['description'] = this.description;
    data['reportType'] = this.reportType;
    return data;
  }
}

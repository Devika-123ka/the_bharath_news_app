class DontRecomendedEntity {
  String? postId;
  String? createdById;
  String? reason;

  DontRecomendedEntity({this.postId, this.createdById, this.reason});

  DontRecomendedEntity.fromJson(Map<String, dynamic> json) {
    postId = json['postId'];
    createdById = json['createdById'];
    reason = json['reason'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['postId'] = this.postId;
    data['createdById'] = this.createdById;
    data['reason'] = this.reason;
    return data;
  }
}

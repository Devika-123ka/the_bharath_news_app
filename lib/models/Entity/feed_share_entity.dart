class FeedShareEntity {
  String? postId;
  String? createdById;

  FeedShareEntity({this.postId, this.createdById});

  FeedShareEntity.fromJson(Map<String, dynamic> json) {
    postId = json['postId'];
    createdById = json['createdById'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['postId'] = this.postId;
    data['createdById'] = this.createdById;
    return data;
  }
}

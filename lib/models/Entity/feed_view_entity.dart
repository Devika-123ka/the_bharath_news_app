class FeedViewEntity {
  String? postId;
  String? createdById;

  FeedViewEntity({this.postId, this.createdById});

  FeedViewEntity.fromJson(Map<String, dynamic> json) {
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

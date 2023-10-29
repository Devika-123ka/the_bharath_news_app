class AddFeedEntity {
  String? title;
  String? content;
  String? contentType;
  String? stage;
  String? feedType;
  String? category;
  String? createdById;
  String? thumbNail;
  String? youTubeUrl;
  String? publishedAt;
  String? status;
  String? district;

  AddFeedEntity(
      {this.title,
      this.content,
      this.contentType,
      this.stage,
      this.feedType,
      this.category,
      this.createdById,
      this.thumbNail,
      this.youTubeUrl,
      this.publishedAt,
      this.status,
      this.district});

  AddFeedEntity.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    content = json['content'];
    contentType = json['contentType'];
    stage = json['stage'];
    feedType = json['feedType'];
    category = json['category'];
    createdById = json['createdById'];
    thumbNail = json['thumbNail'];
    youTubeUrl = json['youTubeUrl'];
    publishedAt = json['publishedAt'];
    status = json['status'];
    district = json['district'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['title'] = this.title;
    data['content'] = this.content;
    data['contentType'] = this.contentType;
    data['stage'] = this.stage;
    data['feedType'] = this.feedType;
    data['category'] = this.category;
    data['createdById'] = this.createdById;
    data['thumbNail'] = this.thumbNail;
    data['youTubeUrl'] = this.youTubeUrl;
    data['publishedAt'] = this.publishedAt;
    data['status'] = this.status;
    data['district'] = this.district;
    return data;
  }
}

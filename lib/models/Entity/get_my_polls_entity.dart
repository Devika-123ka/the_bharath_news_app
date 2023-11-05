class PollsEntity {
  String? page;
  String? size;
  String? createdById;
  String? feedType;

  PollsEntity({this.page, this.size, this.createdById, this.feedType});

  PollsEntity.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    size = json['size'];
    createdById = json['createdById'];
    feedType = json['feedType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['page'] = this.page;
    data['size'] = this.size;
    data['createdById'] = this.createdById;
    data['feedType'] = this.feedType;
    return data;
  }
}

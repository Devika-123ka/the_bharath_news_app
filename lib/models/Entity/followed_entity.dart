class FollowedEntity {
  String? userId;
  String? page;
  String? size;

  FollowedEntity({this.userId, this.page, this.size});

  FollowedEntity.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    page = json['page'];
    size = json['size'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userId'] = this.userId;
    data['page'] = this.page;
    data['size'] = this.size;
    return data;
  }
}

class ActiveEntity {
  String? page;
  String? size;
  String? status;
  String? createdById;
  String? feedType;

  ActiveEntity(
      {this.page, this.size, this.status, this.createdById, this.feedType});

  ActiveEntity.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    size = json['size'];
    status = json['status'];
    createdById = json['createdById'];
    feedType = json['feedType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['page'] = this.page;
    data['size'] = this.size;
    data['status'] = this.status;
    data['createdById'] = this.createdById;
    data['feedType'] = this.feedType;
    return data;
  }
}

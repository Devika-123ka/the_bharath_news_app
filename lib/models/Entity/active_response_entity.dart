class ActiveEntity {
  String? page;
  String? size;
  String? status;
  String? createdById;
  String? contentType;

  ActiveEntity(
      {this.page, this.size, this.status, this.createdById, this.contentType});

  ActiveEntity.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    size = json['size'];
    status = json['status'];
    createdById = json['createdById'];
    contentType = json['contentType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['page'] = this.page;
    data['size'] = this.size;
    data['status'] = this.status;
    data['createdById'] = this.createdById;
    data['contentType'] = this.contentType;
    return data;
  }
}

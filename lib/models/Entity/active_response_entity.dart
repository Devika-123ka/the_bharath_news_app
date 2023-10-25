class ActiveResponseEntity {
  String? page;
  String? size;
  String? status;
  String? createdById;

  ActiveResponseEntity({this.page, this.size, this.status, this.createdById});

  ActiveResponseEntity.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    size = json['size'];
    status = json['status'];
    createdById = json['createdById'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['page'] = this.page;
    data['size'] = this.size;
    data['status'] = this.status;
    data['createdById'] = this.createdById;
    return data;
  }
}

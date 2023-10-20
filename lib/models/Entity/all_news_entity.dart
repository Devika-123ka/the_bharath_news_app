class AllNewsEntity {
  String? page;
  String? size;
  String? createdById;

  AllNewsEntity({this.page, this.size, this.createdById});

  AllNewsEntity.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    size = json['size'];
    createdById = json['createdById'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['page'] = this.page;
    data['size'] = this.size;
    data['createdById'] = this.createdById;
    return data;
  }
}

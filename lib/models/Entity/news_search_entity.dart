class NewsSearchEntity {
  String? page;
  String? size;
  String? createdById;
  String? search;

  NewsSearchEntity({this.page, this.size, this.createdById, this.search});

  NewsSearchEntity.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    size = json['size'];
    createdById = json['createdById'];
    search = json['search'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['page'] = this.page;
    data['size'] = this.size;
    data['createdById'] = this.createdById;
    data['search'] = this.search;
    return data;
  }
}

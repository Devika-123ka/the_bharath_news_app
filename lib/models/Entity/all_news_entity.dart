class AllNewsEntity {
  String? page;
  String? size;

  AllNewsEntity({this.page, this.size});

  AllNewsEntity.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    size = json['size'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['page'] = this.page;
    data['size'] = this.size;
    return data;
  }
}

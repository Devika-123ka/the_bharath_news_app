class GetLikesEntity {
  String? createdById;

  GetLikesEntity({this.createdById});

  GetLikesEntity.fromJson(Map<String, dynamic> json) {
    createdById = json['createdById'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['createdById'] = this.createdById;
    return data;
  }
}

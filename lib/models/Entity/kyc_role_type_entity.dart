class KycRoleTypeEntity {
  String? id;
  String? roleType;

  KycRoleTypeEntity({this.id, this.roleType});

  KycRoleTypeEntity.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    roleType = json['roleType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['roleType'] = this.roleType;
    return data;
  }
}

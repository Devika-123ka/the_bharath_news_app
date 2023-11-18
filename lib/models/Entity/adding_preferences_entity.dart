class AddPreferenceEntity {
  String? state;
  String? districts;
  String? category;
  String? userId;

  AddPreferenceEntity({this.state, this.districts, this.category, this.userId});

  AddPreferenceEntity.fromJson(Map<String, dynamic> json) {
    state = json['state'];
    districts = json['districts'];
    category = json['category'];
    userId = json['userId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['state'] = this.state;
    data['districts'] = this.districts;
    data['category'] = this.category;
    data['userId'] = this.userId;
    return data;
  }
}

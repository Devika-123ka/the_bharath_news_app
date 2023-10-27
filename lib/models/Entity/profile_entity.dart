class ProfileEntity {
  String? id;
  String? displayName;
  String? gender;
  String? dateOfBirth;
  String? roleType;
  String? email;
  String? profileImage;
  String? coverImage;

  ProfileEntity(
      {this.id,
      this.displayName,
      this.gender,
      this.dateOfBirth,
      this.roleType,
      this.email,
      this.profileImage,
      this.coverImage});

  ProfileEntity.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    displayName = json['displayName'];
    gender = json['gender'];
    dateOfBirth = json['dateOfBirth'];
    roleType = json['roleType'];
    email = json['email'];
    profileImage = json['profileImage'];
    coverImage = json['coverImage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['displayName'] = this.displayName;
    data['gender'] = this.gender;
    data['dateOfBirth'] = this.dateOfBirth;
    data['roleType'] = this.roleType;
    data['email'] = this.email;
    data['profileImage'] = this.profileImage;
    data['coverImage'] = this.coverImage;
    return data;
  }
}

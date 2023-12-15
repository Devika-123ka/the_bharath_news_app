class ProfileEntity {
  String? id;
  String? firstName;
  String? gender;
  String? dateOfBirth;
  String? email;
  String? profileImage;
  String? coverImage;

  ProfileEntity(
      {this.id,
      this.firstName,
      this.gender,
      this.dateOfBirth,
      this.email,
      this.profileImage,
      this.coverImage});

  ProfileEntity.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['firstName'];
    gender = json['gender'];
    dateOfBirth = json['dateOfBirth'];
    email = json['email'];
    profileImage = json['profileImage'];
    coverImage = json['coverImage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['firstName'] = this.firstName;
    data['gender'] = this.gender;
    data['dateOfBirth'] = this.dateOfBirth;
    data['email'] = this.email;
    data['profileImage'] = this.profileImage;
    data['coverImage'] = this.coverImage;
    return data;
  }
}

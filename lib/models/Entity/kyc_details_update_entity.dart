class KycUserDetailsEntity {
  String? id;
  String? displayName;
  String? address;
  String? adharNo;
  String? kycStatus;
  String? dateOfBirth;
  String? gender;

  KycUserDetailsEntity(
      {this.id,
      this.displayName,
      this.address,
      this.adharNo,
      this.kycStatus,
      this.dateOfBirth,
      this.gender});

  KycUserDetailsEntity.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    displayName = json['displayName'];
    address = json['address'];
    adharNo = json['adharNo'];
    kycStatus = json['KycStatus'];
    dateOfBirth = json['dateOfBirth'];
    gender = json['gender'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['displayName'] = this.displayName;
    data['address'] = this.address;
    data['adharNo'] = this.adharNo;
    data['KycStatus'] = this.kycStatus;
    data['dateOfBirth'] = this.dateOfBirth;
    data['gender'] = this.gender;
    return data;
  }
}

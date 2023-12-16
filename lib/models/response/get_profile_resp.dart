class GetProfileResp {
  int? status;
  String? message;
  Response? response;

  GetProfileResp({this.status, this.message, this.response});

  GetProfileResp.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    response = json['response'] != null
        ? new Response.fromJson(json['response'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.response != null) {
      data['response'] = this.response!.toJson();
    }
    return data;
  }
}

class Response {
  String? id;
  String? kycStatus;
  String? address;
  String? gender;
  String? roleType;
  String? profileImage;
  String? status;
  String? displayName;
  String? dateOfBirth;
  String? phoneNumber;
  String? email;
  String? adharNo;
  String? coverImage;
  dynamic adharFullName;
  dynamic adharDateOfBirth;
  bool? adharVerified;
  String? createdAt;
  dynamic password;
  dynamic adharGender;
  String? firstName;

  Response(
      {this.id,
      this.kycStatus,
      this.address,
      this.gender,
      this.roleType,
      this.profileImage,
      this.status,
      this.displayName,
      this.dateOfBirth,
      this.phoneNumber,
      this.email,
      this.adharNo,
      this.coverImage,
      this.adharFullName,
      this.adharDateOfBirth,
      this.adharVerified,
      this.createdAt,
      this.password,
      this.adharGender,
      this.firstName});

  Response.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    kycStatus = json['KycStatus'];
    address = json['address'];
    gender = json['gender'];
    roleType = json['roleType'];
    profileImage = json['profileImage'];
    status = json['status'];
    displayName = json['displayName'];
    dateOfBirth = json['dateOfBirth'];
    phoneNumber = json['phoneNumber'];
    email = json['email'];
    adharNo = json['adharNo'];
    coverImage = json['coverImage'];
    adharFullName = json['adharFullName'];
    adharDateOfBirth = json['adharDateOfBirth'];
    adharVerified = json['adharVerified'];
    createdAt = json['createdAt'];
    password = json['password'];
    adharGender = json['adharGender'];
    firstName = json['firstName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['KycStatus'] = this.kycStatus;
    data['address'] = this.address;
    data['gender'] = this.gender;
    data['roleType'] = this.roleType;
    data['profileImage'] = this.profileImage;
    data['status'] = this.status;
    data['displayName'] = this.displayName;
    data['dateOfBirth'] = this.dateOfBirth;
    data['phoneNumber'] = this.phoneNumber;
    data['email'] = this.email;
    data['adharNo'] = this.adharNo;
    data['coverImage'] = this.coverImage;
    data['adharFullName'] = this.adharFullName;
    data['adharDateOfBirth'] = this.adharDateOfBirth;
    data['adharVerified'] = this.adharVerified;
    data['createdAt'] = this.createdAt;
    data['password'] = this.password;
    data['adharGender'] = this.adharGender;
    data['firstName'] = this.firstName;
    return data;
  }
}

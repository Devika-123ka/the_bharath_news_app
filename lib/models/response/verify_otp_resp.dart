class VerifyOtpResp {
  int? status;
  String? message;
  bool? accountExist;
  Response? response;

  VerifyOtpResp({this.status, this.message, this.accountExist, this.response});

  VerifyOtpResp.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    accountExist = json['accountExist'];
    response = json['response'] != null
        ? new Response.fromJson(json['response'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    data['accountExist'] = this.accountExist;
    if (this.response != null) {
      data['response'] = this.response!.toJson();
    }
    return data;
  }
}

class Response {
  String? id;
  String? firstName;
  String? lastName;
  String? email;
  String? phoneNumber;
  String? gender;
  String? dateOfBirth;
  dynamic profileImage;
  dynamic displayName;
  String? status;
  dynamic roleType;
  String? kycStatus;
  dynamic password;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  String? token;

  Response(
      {this.id,
      this.firstName,
      this.lastName,
      this.email,
      this.phoneNumber,
      this.gender,
      this.dateOfBirth,
      this.profileImage,
      this.displayName,
      this.status,
      this.roleType,
      this.kycStatus,
      this.password,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.token});

  Response.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    email = json['email'];
    phoneNumber = json['phoneNumber'];
    gender = json['gender'];
    dateOfBirth = json['dateOfBirth'];
    profileImage = json['profileImage'];
    displayName = json['displayName'];
    status = json['status'];
    roleType = json['roleType'];
    kycStatus = json['KycStatus'];
    password = json['password'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    deletedAt = json['deletedAt'];
    token = json['token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['firstName'] = this.firstName;
    data['lastName'] = this.lastName;
    data['email'] = this.email;
    data['phoneNumber'] = this.phoneNumber;
    data['gender'] = this.gender;
    data['dateOfBirth'] = this.dateOfBirth;
    data['profileImage'] = this.profileImage;
    data['displayName'] = this.displayName;
    data['status'] = this.status;
    data['roleType'] = this.roleType;
    data['KycStatus'] = this.kycStatus;
    data['password'] = this.password;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['deletedAt'] = this.deletedAt;
    data['token'] = this.token;
    return data;
  }
}

class CategoryResp {
  int? status;
  String? message;
  List<CategoryResponse>? response;

  CategoryResp({this.status, this.message, this.response});

  CategoryResp.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['response'] != null) {
      response = <CategoryResponse>[];
      json['response'].forEach((v) {
        response!.add(new CategoryResponse.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.response != null) {
      data['response'] = this.response!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CategoryResponse {
  String? categoryName;
  String? categoryType;
  String? status;
  Null image;

  CategoryResponse({this.categoryName, this.categoryType, this.status, this.image});

  CategoryResponse.fromJson(Map<String, dynamic> json) {
    categoryName = json['categoryName'];
    categoryType = json['categoryType'];
    status = json['status'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['categoryName'] = this.categoryName;
    data['categoryType'] = this.categoryType;
    data['status'] = this.status;
    data['image'] = this.image;
    return data;
  }
}

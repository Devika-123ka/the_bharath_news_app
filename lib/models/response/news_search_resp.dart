// class SearchNewsResp {
//   int? status;
//   String? message;
//   List<Null>? response;
//   int? count;

//   SearchNewsResp({this.status, this.message, this.response, this.count});

//   SearchNewsResp.fromJson(Map<String, dynamic> json) {
//     status = json['status'];
//     message = json['message'];
//     if (json['response'] != null) {
//       response = <Null>[];
//       json['response'].forEach((v) {
//         response!.add(new Null.fromJson(v));
//       });
//     }
//     count = json['count'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['status'] = this.status;
//     data['message'] = this.message;
//     if (this.response != null) {
//       data['response'] = this.response!.map((v) => v.toJson()).toList();
//     }
//     data['count'] = this.count;
//     return data;
//   }
// }

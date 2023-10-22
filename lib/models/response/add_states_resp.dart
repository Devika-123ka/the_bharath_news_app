class AddStatesResp {
    int ?status;
    String? message;
    List<AddStatesResponse>? response;

    AddStatesResp({
         this.status,
         this.message,
         this.response,
    });
 AddStatesResp.fromJson(Map<String, dynamic> json){
  status = json['status'];
    message = json['message'];
  if (json['response'] != null){
   response = <AddStatesResponse>[];
   json['response'].forEach((v) {
        response!.add(new AddStatesResponse.fromJson(v));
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

class AddStatesResponse {
    String ?state;
    List<String>? districts;

    AddStatesResponse({
         this.state,
        this.districts,
    });
    AddStatesResponse.fromJson(Map<String, dynamic> json) {
      state=json["state"];
      if (json["districts"] != null){
         districts = List<String>.from(json["districts"]);
      }
    }
   Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['state'] = this.state;
    data['districts'] = this.districts;
    return data;
   } 
}

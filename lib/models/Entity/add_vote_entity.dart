class AddVoteEntity {
  String? postId;
  String? createdById;
  String? voteType;

  AddVoteEntity({this.postId, this.createdById, this.voteType});

  AddVoteEntity.fromJson(Map<String, dynamic> json) {
    postId = json['postId'];
    createdById = json['createdById'];
    voteType = json['voteType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['postId'] = this.postId;
    data['createdById'] = this.createdById;
    data['voteType'] = this.voteType;
    return data;
  }
}

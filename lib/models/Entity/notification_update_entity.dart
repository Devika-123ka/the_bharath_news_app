class NotificationUpdateEntity {
  String? id;
  String? viewStatus;

  NotificationUpdateEntity({this.id, this.viewStatus});

  NotificationUpdateEntity.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    viewStatus = json['viewStatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['viewStatus'] = this.viewStatus;
    return data;
  }
}

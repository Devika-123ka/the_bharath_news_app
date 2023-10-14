class FeedStaticDataRes {
  List<NewsFeed>? newsFeed;

  FeedStaticDataRes({this.newsFeed});

  FeedStaticDataRes.fromJson(Map<String, dynamic> json) {
    if (json['news_feed'] != null) {
      newsFeed = <NewsFeed>[];
      json['news_feed'].forEach((v) {
        newsFeed!.add(new NewsFeed.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.newsFeed != null) {
      data['news_feed'] = this.newsFeed!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class NewsFeed {
  int? id;
  String? title;
  String? description;
  String? source;
  String? timestamp;
  String? url;

  NewsFeed(
      {this.id,
      this.title,
      this.description,
      this.source,
      this.timestamp,
      this.url});

  NewsFeed.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    source = json['source'];
    timestamp = json['timestamp'];
    url = json['url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['description'] = this.description;
    data['source'] = this.source;
    data['timestamp'] = this.timestamp;
    data['url'] = this.url;
    return data;
  }
}
